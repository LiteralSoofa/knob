extends Node


const BANNER_ID := "ca-app-pub-3152360879626574/8524808459" #"ca-app-pub-3940256099942544/6300978111"
var ad_view: AdView


func _ready() -> void:
	MobileAds.initialize()
	await get_tree().create_timer(2).timeout
	ad_view = AdView.new(BANNER_ID, AdSize.get_current_orientation_anchored_adaptive_banner_ad_size(AdSize.FULL_WIDTH), AdPosition.BOTTOM)
	ad_view.load_ad(AdRequest.new())
	register_ad_listener()


func register_ad_listener() -> void:
	if ad_view != null:
		var ad_listener := AdListener.new()

		ad_listener.on_ad_failed_to_load = on_ad_failed_to_load
		ad_listener.on_ad_closed = on_ad_closed
		ad_listener.on_ad_loaded = on_ad_loaded

		ad_view.ad_listener = ad_listener


func on_ad_failed_to_load() -> void:
	Game.instance.fake_ad.modulate = Color.WHITE


func on_ad_closed() -> void:
	Game.instance.fake_ad.modulate = Color.WHITE


func on_ad_loaded() -> void:
	Game.instance.fake_ad.modulate = Color.TRANSPARENT
