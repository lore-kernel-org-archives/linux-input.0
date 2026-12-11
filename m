Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022557;
	b=LvsjByd+SR3fchNG86Rz1boMz84TfgOZiSqNLNDDDNPlo6xXrDBB5FlBF5Yquz/0ytfW
	 w7TDKqdq01Kgo5Pjt4KgDEc2TDZZKr92AoZUg3kfsivi7Phq7tLhBUqYMnpLe9E5DYyaC
	 qXFtnX7wIyBGWWlgKObIm3ooXtaKQA5uolwh8ee4RHHPxtNCT6FKSZ66O9VV43KWhhMPU
	 +sxbvg5e6w1qTIw46xDu9nMStPdQQAT82kLAFtAF7DCF/Fp8OPFvkK1YOtHo0qJ8PuQn2
	 vihIKOp7XXqB8QsSYPgGRLnd5UKWDaldOheGBPwgFI2VN3poJtgWPiWX4sXqnEmNonQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022557;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5xPQCUr8fozHfd4Xa/apNxzw5WNvWz1HLSPdd9KIyEw=;
	b=Nf4+mR9UJK+ysF1zf3a307VW+KVaX+/P221+x1dLCDGj/EBEGcwNgJvySK/tiJoWSlBk
	 ai10gP9rEFGOrNgebmzYVmhh3HWABHAkJ2FcHhlDbgiT2HzhM5ht0CLKO0uUlnBpwb6kS
	 beV01XUEStcWe8AT9g8U9eB8WObNxZqR45SfGL5Wu1EPJawiL8ZjmOzbqBUOpjb9+89/S
	 emJBrjZ0NjMDNzjUAgKrvJlxsP9QtupC9xom5fwkeTy68nOmaPc9XfKFUt59sXfBg/mIW
	 1PIFwkDul4smqtGMnNekQaG9miZxmTlEABS0BgwqfNa2byqZluhXd1hzoZjhKCJabtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EH2MwyBX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B35606A32F;
	Fri, 11 Dec 2026 20:55:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EH2MwyBX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 581BC1F01563;
	Fri, 11 Dec 2026 20:55:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022557;
	bh=5xPQCUr8fozHfd4Xa/apNxzw5WNvWz1HLSPdd9KIyEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EH2MwyBXxeCPrR5mmKqnVymTdhTtb66+njKg/MZu49laC08L73y00UvMH4NlOK3MN
	 x7tNo5lhephk8Jjv0RFM0hHs6pEuHUXK1vWcD3mdIVP1XyekHcE7BdkMgHMoskbxjk
	 CRa02d6ulyXmF6HhaiURWOXEnDnIW2dqSzG5aexZsil5zfk+h9drsjMqM8JoBOTqSy
	 avgVHWw96jM+mEZwEFyf3TABE//M8Xq3zTumCJBPyPLvV0aPAT69LMFgnalf3iLTwY
	 v8bmFMUMhGIUAg2m3zdH4K2ApybIsurY5aCT749RHHR5Kt5wv+/4P1fhuQXG9jmhmz
	 93wShhs1KP56A==
Message-ID: <sashiko-outbox-264587@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] ALSA: usb-audio: Handle the EPOS GSX 1000 v2
 volume ring in the driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Aleksandrov" <aladex@gmail.com>
Cc: linux-input@vger.kernel.org, linux-sound@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-gsx1000-v4-2-3a666a1d548a@gmail.com>
References: <20261211-gsx1000-v4-0-3a666a1d548a@gmail.com>
 <20261211-gsx1000-v4-2-3a666a1d548a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 20:55:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ALSA: usb-audio: GSX 1000 input filter not unregistered on
  mixer disconnect
- [Medium] ALSA: usb-audio: snd_gsx1000_ring_work() races with probe and
  resume autopm
- [Medium] ALSA: usb-audio: snd_gsx1000_ring_work() races with system
  suspend
- [Low] ALSA: usb-audio: duplicated input_handler connect/disconnect in
  mixer_quirks
--

commit 191e931ebf23999e21079b2a4fc306d7f99e51e0
Author: Andrei Aleksandrov <aladex@gmail.com>

ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the driver

This commit registers an input handler for the EPOS GSX 1000 v2 that
intercepts KEY_VOLUMEUP and KEY_VOLUMEDOWN events from the card's HID
interface and steps the mixer volume control in a work item.

Link: https://github.com/Aladex/epos-gsx

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index 1fe3ef8ee2a25..5660f694d84ee 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c

[ ... ]

> @@ -4828,10 +4835,151 @@ static const struct snd_kcontrol_new snd_gsx1000=
_vol_control =3D {
>  	.tlv =3D { .p =3D snd_gsx1000_vol_tlv },
>  };
> =20
> +/*
> + * The ring keeps sending Vol+/Vol- until the host volume matches the ri=
ng
> + * position, one detent per event.  Answer these requests here instead of
> + * passing them on as global volume keys, so the desktop does not apply =
its
> + * own step size to them and only this card is affected.
> + */
> +static void snd_gsx1000_ring_work(struct work_struct *work)
> +{
> +	struct snd_gsx1000_vol *vol =3D
> +		container_of(work, struct snd_gsx1000_vol, ring_work);
> +	int delta =3D atomic_xchg(&vol->ring_delta, 0);
> +	int value, changed;
> +
> +	if (!delta)
> +		return;
> +
> +	CLASS(snd_usb_lock, pm)(vol->list.mixer->chip);
> +	if (pm.err < 0)
> +		return;
> +
> +	scoped_guard(mutex, &vol->lock) {
> +		value =3D clamp_t(int, vol->value + delta * SND_GSX1000_RING_STEP,
> +				0, SND_GSX1000_VOL_STEPS);
> +		changed =3D __snd_gsx1000_vol_set(vol, value);
> +	}
> +	if (changed > 0)
> +		snd_ctl_notify(vol->list.mixer->chip->card,
> +			       SNDRV_CTL_EVENT_MASK_VALUE, &vol->list.kctl->id);
> +}

[Severity: Medium]
Can snd_gsx1000_ring_work() race with usb_audio_resume() and
usb_audio_probe() to cause unbalanced usb_autopm_put_interface() calls?

usb_audio_resume() increments chip->active without calling
usb_autopm_get_interface(), then calls snd_gsx1000_vol_resume(), which
holds vol->lock across two synchronous USB control transfers.  Unlike
userspace control writes that wait in snd_power_ref_and_wait(),
snd_gsx1000_ring_work() runs directly from HID events:

CPU0 (resume)                     CPU1 (kworker)
usb_audio_resume()
  atomic_inc(&chip->active)
  snd_gsx1000_vol_resume()
    mutex_lock(&vol->lock)
                                  snd_gsx1000_ring_work()
                                    snd_usb_autoresume()  // 1->2, no get
                                    mutex_lock(&vol->lock) // blocks
    mutex_unlock(&vol->lock)
  atomic_dec(&chip->active)
                                    mutex_unlock(&vol->lock)
                                    snd_usb_autosuspend() // 1->0
                                      usb_autopm_put_interface()
                                        <-- unbalanced put / underflow

Because snd_usb_autoresume() only calls usb_autopm_get_interface() on a
0 -> 1 transition while snd_usb_autosuspend() puts every interface on
1 -> 0, this underflows the runtime PM usage count in
rpm_drop_usage_count() or autosuspends active audio interfaces.

The same unbalanced put can happen during usb_audio_probe() because
snd_gsx1000_ih_register() runs before usb_audio_probe() publishes
chip->intf[] and chip->num_interfaces and drops its unpaired chip->active
count; on weakly ordered CPUs, racing with those plain stores can also
observe an incremented chip->num_interfaces while chip->intf[i] is still
NULL, causing a NULL pointer dereference in usb_autopm_put_interface().

> +
> +#if IS_REACHABLE(CONFIG_INPUT)
> +static bool snd_gsx1000_ih_filter(struct input_handle *handle,
> +				  unsigned int type, unsigned int code,
> +				  int value)
> +{
> +	struct snd_gsx1000_vol *vol =3D
> +		container_of(handle->handler, struct snd_gsx1000_vol, ih);
> +
> +	if (type !=3D EV_KEY ||
> +	    (code !=3D KEY_VOLUMEUP && code !=3D KEY_VOLUMEDOWN))
> +		return false;
> +
> +	/* Act on presses only; swallow releases and repeats as well */
> +	if (value =3D=3D 1) {
> +		atomic_add(code =3D=3D KEY_VOLUMEUP ? 1 : -1, &vol->ring_delta);
> +		schedule_work(&vol->ring_work);
> +	}
> +	return true;
> +}

[Severity: Medium]
Can snd_gsx1000_ring_work() submit USB control URBs after
usb_audio_suspend() returns during system suspend?

schedule_work() queues onto the non-freezable system_percpu_wq, and
snd_gsx1000_ring_work() relies only on CLASS(snd_usb_lock, pm), whose
usb_autopm_get_interface() does not serialize against PM-core system
suspend.  Unlike snd_ctl_elem_write_user(), it does not call
snd_power_ref_and_wait(), and no suspend callback quiesces the work.

A ring event arriving right before HID suspend can therefore run
snd_gsx1000_vol_write() concurrently with usb_suspend_device(), leaving
only one channel updated with vol->synced cleared, or fail with
-EHOSTUNREACH and drop the delta already consumed by atomic_xchg().
Queueing ring_work on system_freezable_wq or synchronizing with
snd_power_ref_and_wait() would prevent this without risking a runtime PM
deadlock from cancel_work_sync() in private_suspend.

[ ... ]

> +static int snd_gsx1000_ih_connect(struct input_handler *handler,
> +				  struct input_dev *dev,
> +				  const struct input_device_id *id)
> +{
> +	struct input_handle *handle;
> +	int err;
> +
> +	handle =3D kzalloc_obj(*handle);
> +	if (!handle)
> +		return -ENOMEM;
> +
> +	handle->dev =3D dev;
> +	handle->handler =3D handler;
> +	handle->name =3D handler->name;
> +
> +	err =3D input_register_handle(handle);
> +	if (err)
> +		goto err_free;
> +
> +	err =3D input_open_device(handle);
> +	if (err)
> +		goto err_unregister;
> +
> +	return 0;
> +
> +err_unregister:
> +	input_unregister_handle(handle);
> +err_free:
> +	kfree(handle);
> +	return err;
> +}
> +
> +static void snd_gsx1000_ih_disconnect(struct input_handle *handle)
> +{
> +	input_close_device(handle);
> +	input_unregister_handle(handle);
> +	kfree(handle);
> +}

[Severity: Low]
snd_gsx1000_ih_connect() and snd_gsx1000_ih_disconnect() are identical to
snd_dualsense_ih_connect() and snd_dualsense_ih_disconnect() earlier in
sound/usb/mixer_quirks.c.  Could these be factored into a shared static
helper pair?

[ ... ]

>  static void snd_gsx1000_vol_free(struct snd_kcontrol *kctl)
>  {
>  	struct snd_gsx1000_vol *vol =3D to_gsx1000_vol(snd_kcontrol_chip(kctl));
> =20
> +#if IS_REACHABLE(CONFIG_INPUT)
> +	if (vol->ih_registered)
> +		input_unregister_handler(&vol->ih);
> +#endif
> +	cancel_work_sync(&vol->ring_work);
>  	mutex_destroy(&vol->lock);
>  	kfree(vol);
>  	kctl->private_data =3D NULL;

[Severity: Medium]
Should vol->ih be unregistered and vol->ring_work cancelled on mixer
disconnect rather than waiting for snd_gsx1000_vol_free()?

When userspace still holds an open ALSA PCM or control file descriptor,
usb_audio_disconnect() defers snd_card_do_free() and
snd_gsx1000_vol_free() via snd_card_free_when_closed().  If the USB audio
interface is unbound while HID interface 5 remains bound,
snd_gsx1000_ih_filter() stays attached, keeps the HID input device open,
and keeps swallowing KEY_VOLUMEUP and KEY_VOLUMEDOWN events while
snd_gsx1000_ring_work() drops them on chip->shutdown.

Detaching vol->ih and cancelling vol->ring_work from a mixer->private_free
callback (called synchronously by snd_usb_mixer_disconnect()) while
keeping vol deallocation in snd_gsx1000_vol_free() would stop filtering
promptly on disconnect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gsx1000-v4=
-0-3a666a1d548a@gmail.com?part=3D2
