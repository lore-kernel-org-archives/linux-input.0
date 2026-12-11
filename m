Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797021289;
	b=oi1hmzSpIGmQ0jjoOHXSmp+6inChmkCT13v7mWSQfc31/d0cds0ZCOasH3fKLs/BhkVe
	 WqyjMPMjqtx7R1TlcmdKumF2Wr0pUhU72JUZN4vbW+WbpVfrIokCzcSfFf4quXVfF1Sva
	 IyBZA93iMpISCiBlYziG0n3qG/yrN4RzyQFRWD7DonJL9cjKgqyb7tpnprlJsw9n5jlPZ
	 +SKQoT7TM3kHmezAPVNPx9VDHjs6bS7w6Cw/cAlz3VHvU6IekqSsK0UC9TUw5k4/jrEnD
	 9MX6ce7wcA5nbsAxE/yc9RcVXuwlLfaiypKU5rCSsxYSsyJEu5q5wVKfdXGiL3owFZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ux/s+0A2ODxGDoue5trFlq4KGuQZTuHJspd9hVckZ6E=;
	b=lKkKZ+7qAEy/8Xm+VhDa8k7pia8t0igVLBTAZ4/gj5FlXOzOUuydh9USAon3vBUH705v
	 juBLEEzlStHcyGns22pmijW+4EMUld600Si1V7b+RCa9TKZ70thSSkR98Kk67Bw0w9N0o
	 BzP8o21dCDmyhGfKI3lR6ab5mOvTSkVUANAPkGMb9snqSssp3/cJooOGiOY01MBBms+/t
	 sTObK/TOPvYlZ/36x7pGKkoNhYwYnJpcmHRKHLn0ShmcF9mUwau1tVf/R+ere1GO7rubu
	 05T8niSm2lYoiM8odqn4ns776Eh7sjbdV0ZzFZ6WwcpHexY1xjuhkqWhQ+d8OWsEwdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FH1TKnwj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 070C2606A327;
	Fri, 11 Dec 2026 20:34:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FH1TKnwj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE861F01563;
	Fri, 11 Dec 2026 20:34:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021288;
	bh=Ux/s+0A2ODxGDoue5trFlq4KGuQZTuHJspd9hVckZ6E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FH1TKnwjD5qpedwF51DR3i6inmmmlsuHKr+o6bLuXblrx1M74eThnBtDqhlsCJl4S
	 Q8Oue0iJa6M2GRxfY7Ih4i7IF6VWs3kOfVyB0BL+hqW0EI3Df4vbkWQOU0wU8LHDmz
	 bpeyqwXc/hRzx+jMUCo+kaqM0yGtwFik7u67wmPuu9BrontcYCKpqCQLtAxp+DF+Id
	 N4/jbT1J8ivNHPQSRytATmoZv5en2mz6bDIHuIBSVX+ppEfyVYwuuJS3X+DnzOx+oz
	 xMysLql5EQ6ZXNOyguQwt+BF+iqOgYgDqCkSf3mI92hWPiAjWukx9T60VwHTdMr+qK
	 myin0/qbomnMQ==
Message-ID: <sashiko-outbox-264552@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] ALSA: usb-audio: Handle the EPOS GSX 1000 v2
 volume ring in the driver
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrei Aleksandrov" <aladex@gmail.com>
Cc: linux-input@vger.kernel.org, linux-sound@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261211-gsx1000-v3-2-9eb49797db58@gmail.com>
References: <20261211-gsx1000-v3-0-9eb49797db58@gmail.com>
 <20261211-gsx1000-v3-2-9eb49797db58@gmail.com>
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
Date: Fri, 11 Dec 2026 20:34:48 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ALSA: usb-audio: snd_gsx1000_ring_work() races with probe and
  suspend/resume
- [Medium] ALSA: usb-audio: GSX 1000 input filter not unregistered on
  mixer disconnect
- [Medium] ALSA: usb-audio: data race and uncommitted vol->value read in
  GSX 1000
- [Medium] ALSA: usb-audio: snd_gsx1000_ring_work() races with system
  suspend
- [Low] ALSA: usb-audio: duplicated input_handler connect/disconnect in
  mixer_quirks
--

commit d3cc5da9015ac7778372da41299403661b5c8abf
Author: Andrei Aleksandrov <aladex@gmail.com>

ALSA: usb-audio: Handle the EPOS GSX 1000 v2 volume ring in the driver

This commit registers an input handler for the EPOS GSX 1000 v2 to intercept
KEY_VOLUMEUP and KEY_VOLUMEDOWN events from its HID interface and step the
driver's PCM Playback Volume control by 2 per detent in a work item.

Link: https://github.com/Aladex/epos-gsx

> diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
> index b340e443efda9..cba79e3401cec 100644
> --- a/sound/usb/mixer_quirks.c
> +++ b/sound/usb/mixer_quirks.c

[ ... ]

> @@ -4825,10 +4832,151 @@ static const struct snd_kcontrol_new snd_gsx1000=
_vol_control =3D {

[ ... ]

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
Does calling __snd_gsx1000_vol_set() here introduce a data race on vol->val=
ue
and expose uncommitted values to snd_gsx1000_vol_get()?

Unlike snd_gsx1000_vol_put(), snd_gsx1000_ring_work() does not hold
card->controls_rwsem, while snd_gsx1000_vol_get() reads READ_ONCE(vol->valu=
e)
without taking vol->lock.  Inside __snd_gsx1000_vol_set(), vol->value is
updated with plain stores before sleeping in snd_gsx1000_vol_write() and
rolled back on error:

sound/usb/mixer_quirks.c:__snd_gsx1000_vol_set() {
    ...
	old =3D vol->value;
	vol->value =3D value;
	err =3D snd_gsx1000_vol_write(vol);
	if (err < 0) {
		vol->value =3D old;
		return err;
	}
    ...
}

A concurrent userspace control read during snd_gsx1000_vol_write() triggers=
 a
KCSAN data race and can observe a speculative volume value that fails to
commit and silently reverts without any notification.  Taking vol->lock in
snd_gsx1000_vol_get(), or passing the target value to snd_gsx1000_vol_write=
()
and committing with WRITE_ONCE(vol->value, value) only after the USB writes
succeed, would avoid both.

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
Can vol->ring_work run during or after system suspend and submit USB control
URBs to a suspending device?

schedule_work() queues onto the non-freezable system_percpu_wq, and
snd_gsx1000_ring_work() only takes CLASS(snd_usb_lock, pm).  Runtime PM via
usb_autopm_get_interface() does not block PM-core system suspend, and unlike
userspace writes in snd_ctl_elem_write_user(), the worker does not wait on
snd_power_ref_and_wait().

If a ring event arrives just before HID suspend, snd_gsx1000_vol_write() can
run after usb_audio_suspend() returns, racing with usb_suspend_device() or
failing with -EHOSTUNREACH and silently losing the consumed ring_delta.
Queueing on system_freezable_wq or synchronizing with
snd_power_ref_and_wait(card) would prevent this.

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
snd_dualsense_ih_connect() and snd_dualsense_ih_disconnect() earlier in this
file.  Could both quirks share a single pair of static helpers?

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
Should vol->ih be unregistered from mixer->private_free during
snd_usb_mixer_disconnect() instead of waiting for snd_gsx1000_vol_free()?

When the USB audio interface is unbound while a userspace client still holds
an open ALSA file descriptor and HID interface 5 remains bound,
snd_card_free_when_closed() defers snd_gsx1000_vol_free().  Because
snd_gsx1000_ih_filter() actively swallows KEY_VOLUMEUP and KEY_VOLUMEDOWN,
the detached handler keeps the HID device open and silently drops all volume
ring events until every ALSA file descriptor closes.

[ ... ]

> @@ -4871,6 +5021,8 @@ static int snd_gsx1000_controls_create(struct usb_m=
ixer_interface *mixer)
>  	if (err < 0)
>  		usb_audio_warn(mixer->chip,
>  			       "GSX 1000: cannot set initial volume: %d\n", err);
> +
> +	snd_gsx1000_ih_register(vol);
>  	return 0;
>  }

[Severity: Medium]
Can snd_gsx1000_ring_work() race with usb_audio_resume() and
usb_audio_probe() to underflow Runtime PM usage counts?

usb_audio_resume() increments chip->active without calling
usb_autopm_get_interface(), then calls snd_usb_mixer_resume() ->
snd_gsx1000_vol_resume(), which holds vol->lock across two synchronous USB
control transfers.  A concurrent snd_gsx1000_ring_work() sees chip->active
already non-zero, skips usb_autopm_get_interface(), and blocks on vol->lock
until after usb_audio_resume() drops its bias:

CPU0 (usb_audio_resume)            CPU1 (kworker)
atomic_inc(&chip->active) /* 0->1 */
snd_usb_mixer_resume()
  snd_gsx1000_vol_resume()
    mutex_lock(&vol->lock)
                                   snd_gsx1000_ring_work()
                                     snd_usb_autoresume()
                                       atomic_inc_return(&chip->active)
                                         /* 1->2, skips autopm_get */
                                     mutex_lock(&vol->lock) /* blocks */
    snd_gsx1000_vol_write()
    mutex_unlock(&vol->lock)
atomic_dec(&chip->active) /* 2->1 */
                                     __snd_gsx1000_vol_set()
                                     mutex_unlock(&vol->lock)
                                     snd_usb_autosuspend()
                                       atomic_dec_and_test(&chip->active)
                                         /* 1->0 */
                                       usb_autopm_put_interface()
                                         <-- underflows usage_count

usb_audio_probe() has the same unpaired chip->active bias and calls
snd_usb_create_mixer() before publishing chip->intf[] and
chip->num_interfaces with plain stores.  If the HID interface is already
bound (for example on driver rebind) and delivers a ring event during probe,
snd_gsx1000_ring_work() can both underflow Runtime PM usage counts and, on
weakly ordered CPUs, read an incremented chip->num_interfaces before
chip->intf[i] is visible, causing a NULL pointer dereference in
usb_autopm_put_interface().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-gsx1000-v3=
-0-9eb49797db58@gmail.com?part=3D2
