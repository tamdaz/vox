require "faker"

@[ADI::Register]
@[ACONA::AsCommand("db:seed")]
class Vox::Commands::DbSeed < ACON::Command
  def initialize(@em : AORM::EntityManagerInterface) : Nil
    super()
  end

  protected def configure : Nil
    self.argument("count", :required, "The number of users to create")
  end

  protected def execute(input : ACON::Input::Interface, output : ACON::Output::Interface) : Status
    iteration = input.argument("count", Int32)

    style = ACON::Style::Athena.new input, output
    progress_bar = style.create_progress_bar(iteration)

    hasher = APH::UserPasswordHasher.new APH::Factory.new({
      Vox::Entities::User => APH::Native.new,
    })

    Fiber::ExecutionContext.default.resize(maximum: System.cpu_count)
    channel = Channel(Nil).new

    progress_bar.start

    iteration.times do
      spawn do
        user = Vox::Entities::User.new
        user.username = Faker::Internet.user_name
        user.password = hasher.hash_password(user, "password")
        user.api_token = Random::Secure.urlsafe_base64(32)

        @em.persist(user)
        channel.send(nil)
        progress_bar.advance
      end
    end

    iteration.times { channel.receive }

    @em.flush
    progress_bar.finish

    Status::SUCCESS
  end
end
