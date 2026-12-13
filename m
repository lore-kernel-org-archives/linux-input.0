Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182483;
	b=JIlQNNJUOo1dVAx8Kl5Ij3KLwCjZ3zsFqxgeoqMM0PlF1KiLfvvAQvBk7/RBeygl4U1I
	 rfEsEuka/T/Ei047Tg0PVi4GNTzg7GSiOP/5eZl3OZH9b4Y2ku9u933nJvFRjqEDn3K2F
	 LuB98mVWPUmFwgT17G5RyQXPM6hY9VpqMKIAWwFi9dPy603Vloplp3R2yaMnylGwRGEoX
	 auTLTq1Wv+BM4YgS+SORIa+0BykAlX+RdF8CSooS/eS22grYzxIysN7dqOmPJ0ahvrhAX
	 2GnS/lUl9JeIDSe6tIsbkh6wqhaJc/bNjd58P0Gc/YAo1PcfCPaa90wCNs6Bl+Spizw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182483;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gOIRDWHgbS+jb6InkKh0/D55p4myS468OqHWhKgo7DI=;
	b=4hp0v91h+KADeXAwvOEjAvOw28UFlWBjds+2AQMSJwdnVEs9THzvGyg9sCJXsEKF34ko
	 us/Mr7IiVXRE9hD6nzPwwxMlpYFQ0OAoOFu1qTanUpvaDstdrwpxxActfPxGdg5aeDvnP
	 17AHhL/eUSip+PD2kctJjxDY71BvwatL2aqSxeVU253jx0UUcQLi9lMM5jTkAqmFeT+wR
	 nTEym21oDqHSKGxByxd9eUtNa76PWNTDHoA+5GtJMSY+AlVUUjuvb9IVJY+MikJqFTbsO
	 rzkMPn+xfUjcmSyHOWrrh9SpI3bLN+qjW2XkUJvLbyxfCF045LEXkqY6O2Fgn7mwalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3NOjFut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4776E606A327;
	Sun, 13 Dec 2026 17:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3NOjFut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45781F00936;
	Sun, 13 Dec 2026 17:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182482;
	bh=gOIRDWHgbS+jb6InkKh0/D55p4myS468OqHWhKgo7DI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H3NOjFuteWd4o9RYQIlxqcxDCY+F210TCqkTCDpHifE+phYNZlNUT+64gYGK7zpbW
	 UgBYgerrQOWCBUa8q/pNyQqb7OWySERaGb3PM3393U/eDbA+9tCfygeZIke9bDUA+/
	 2GKLyWoMwb99zaxHmlfpqBpXhgr45TXcRi8Bou4HvUO9W83Od1LwrcAb1wMcBZ5S7N
	 PYYoAMSwCygjRv9WuETfC9MQp6ZrtsNbubWQpFIUc9BhhY0uty3d7ocG6OlpgdqUkN
	 ISE3z76cF9mEQDfSAECF/IHDCHKWR54ehZDFip2E82+HWPZrDy5FSs4ZqP5GNNdL/U
	 mk09heapdWEow==
Message-ID: <sashiko-outbox-267066@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/9] HID: core: Protect hid->inputs traversal in
 hid_check_keys_pressed()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-input@vger.kernel.org, linux-usb@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261213170910.3500930-2-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
 <20261213170910.3500930-2-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 17:21:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: split driver_input_lock trylock in
  hid_check_keys_pressed() desyncs PM
- [Medium] HID: hid_check_keys_pressed() doubles semaphore lock cycles
  per USB URB
- [Medium] HID: usbhid: usbhid_close() leaves HID_KEYS_PRESSED set on
  ALWAYS_POLL devices
--

commit 62032c1a52f80da84950aae4bdfbdb9b3ddc6fdf
Author: Lee Jones <lee@kernel.org>

HID: core: Protect hid->inputs traversal in hid_check_keys_pressed()

This commit guards hid_check_keys_pressed() with down_trylock() on
hid->driver_input_lock, returning -EBUSY on contention, and updates
usbhid to leave HID_KEYS_PRESSED unchanged on -EBUSY while clearing it
in usbhid_close() and usbhid_stop().

> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index b4fd482d39d2f..ea593bb1320dd 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -3216,18 +3216,26 @@ EXPORT_SYMBOL_GPL(hid_unregister_driver);
>  int hid_check_keys_pressed(struct hid_device *hid)
>  {
>  	struct hid_input *hidinput;
> +	int ret =3D 0;
>  	int i;
> =20
> +	if (down_trylock(&hid->driver_input_lock))
> +		return -EBUSY;
> +
>  	if (!(hid->claimed & HID_CLAIMED_INPUT))
> -		return 0;
> +		goto out;
> =20
>  	list_for_each_entry(hidinput, &hid->inputs, list) {
>  		for (i =3D 0; i < BITS_TO_LONGS(KEY_MAX); i++)
> -			if (hidinput->input->key[i])
> -				return 1;
> +			if (hidinput->input->key[i]) {
> +				ret =3D 1;
> +				goto out;
> +			}
>  	}
> =20
> -	return 0;
> +out:
> +	up(&hid->driver_input_lock);
> +	return ret;
>  }

[Severity: Medium]
Does taking hid->driver_input_lock here add an avoidable lock round-trip
on every USB HID interrupt-IN completion?

hid_irq_in() calls hid_check_keys_pressed() immediately after
hid_safe_input_report() releases hid->driver_input_lock in
__hid_input_report().  Because both down_trylock() and up() acquire
sem->lock with raw_spin_lock_irqsave(), every input packet (including
from 1000-8000 Hz mice and tablets) now incurs four IRQ-disabling
spinlock cycles instead of two.

Checking pressed keys under the same hid->driver_input_lock hold as
hid_safe_input_report(), or protecting hid->inputs with RCU, would avoid
the extra round-trip.

> diff --git a/drivers/hid/usbhid/hid-core.c b/drivers/hid/usbhid/hid-core.c
> index d7cf2b56e1177..fb86e7a8a7497 100644
> --- a/drivers/hid/usbhid/hid-core.c
> +++ b/drivers/hid/usbhid/hid-core.c
> @@ -292,9 +292,10 @@ static void hid_irq_in(struct urb *urb)
>  			 * because most keyboards don't wake up when
>  			 * a key is released
>  			 */
> -			if (hid_check_keys_pressed(hid))
> +			status =3D hid_check_keys_pressed(hid);
> +			if (status > 0)
>  				set_bit(HID_KEYS_PRESSED, &usbhid->iofl);
> -			else
> +			else if (status =3D=3D 0)
>  				clear_bit(HID_KEYS_PRESSED, &usbhid->iofl);
>  		}
>  		break;

[Severity: Medium]
Can splitting the hid->driver_input_lock acquisition between
hid_safe_input_report() and hid_check_keys_pressed() leave
HID_KEYS_PRESSED out of sync with the actual key state?

When a sleepable waiter is queued on hid->driver_input_lock while
__hid_input_report() runs, up() transfers ownership directly to that
waiter without incrementing sem->count, so the immediately following
down_trylock() in hid_check_keys_pressed() returns -EBUSY:

CPU0 (<softirq>)                  CPU1
hid_irq_in()
  hid_safe_input_report()
    down_trylock(driver_input_lock)
    /* clears final held key */
                                  asus_kbd_wmi_fan()
                                    down(driver_input_lock)  /* queued */
    up(driver_input_lock)
      /* hands lock to CPU1,
         sem->count stays 0 */
  hid_check_keys_pressed()
    down_trylock(driver_input_lock)  <-- -EBUSY, HID_KEYS_PRESSED stays set

Because usbhid_parse() sets infinite idle duration via hid_set_idle(),
keyboards send no periodic reports to refresh the flag.  A missed
release leaves HID_KEYS_PRESSED set so hid_suspend() rejects runtime
autosuspend indefinitely; a missed press allows suspend with a key held.

Checking pressed keys before releasing hid->driver_input_lock in the
report path would close this gap.

[ ... ]

> @@ -765,6 +766,7 @@ static void usbhid_close(struct hid_device *hid)
>  	if (!(hid->quirks & HID_QUIRK_ALWAYS_POLL)) {
>  		hid_cancel_delayed_stuff(usbhid);
>  		usb_kill_urb(usbhid->urbin);
> +		clear_bit(HID_KEYS_PRESSED, &usbhid->iofl);
>  		usbhid->intf->needs_remote_wakeup =3D 0;
>  	}

[Severity: Medium]
Does skipping clear_bit(HID_KEYS_PRESSED, &usbhid->iofl) for
HID_QUIRK_ALWAYS_POLL devices leave runtime autosuspend blocked while
the device is closed?

usbhid_close() clears HID_OPENED unconditionally, after which
hid_irq_in() exits early before calling hid_check_keys_pressed().  If a
HID_QUIRK_ALWAYS_POLL device is closed while HID_KEYS_PRESSED is set, no
later report can clear it, so hid_suspend() keeps returning -EBUSY on
every autosuspend attempt until the device is reopened or stopped.

Note that because usbhid->urbin stays active for HID_QUIRK_ALWAYS_POLL
devices, moving clear_bit(HID_KEYS_PRESSED, &usbhid->iofl) outside the
quirk check also needs synchronization with an in-flight hid_irq_in()
that already passed the HID_OPENED check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213170910.3500=
930-1-lee@kernel.org?part=3D1
