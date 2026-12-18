@[AORMA::Entity]
@[AORMA::Table(name: "medias")]
@[ASRA::ExclusionPolicy(:all)]
@[ASRA::AccessorOrder(
  :custom,
  order: %w[id entity_id entity_name file_name]
)]
class Vox::Entities::Media < AORM::Entity
  include ASR::Serializable

  @[AORMA::Column]
  @[AORMA::ID]
  @[AORMA::GeneratedValue]
  @[ASRA::Expose]
  property! id : Int64

  @[AORMA::Column]
  @[ASRA::Expose]
  property! entity_id : Int64

  @[AORMA::Column]
  @[ASRA::Expose]
  property! entity_name : String

  @[AORMA::Column]
  @[ASRA::Expose]
  property! file_name : String

  def initialize; end
end
