Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632948;
	b=vFg3oV7XrlF1HH4UktuXeMxIYZYuAzIsY9b5EqOjmDb2O5xBvwO3k9q4VSbC7UXHu5LV
	 82IVDaL1loKduytrqLq7iwoe1dVLUlov/JMyIMYLVY7Asg500k48DKg/TVWanjUe7XOKf
	 dgxSlALhvkrWY3eGMsrBF2wggGFgjlbH9Ol5UwdxzANvYuFLcHWaHkKxnMIK/bjAvqN0m
	 BaQpSVchSQx8VD6AEx7+5rOFxRFmVLZ9sWLpAd4jAuAPYn5uSDM64rra81RyCJ7zOTQHH
	 fGHzFZfND6zq7jAT5EIXzu6VRHzLFcvwii7lafWv6R1m/bqC3l1PZ8rHnD0XlMySq4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=vWTMbYSbxZNvvWFHx7BaBcsm+WYhh0ahKLWNNzLuxJc=;
	b=2b5txyT704PCf37/CeFonrht7KFxLcxB8bL0+CyEi37z7rTONFp1e9qjkaJkcK5U+Z69
	 DFh4wIwBB2PIgVnTcmitSWpEjt5HnNaKiS+2P1sNtdHiuTizFHXJX71es8haBfXcXhHcn
	 0CEBCFuycbqJERZ5Vm5oIG+scWPQ30fhxivlYzTeK9N493tz4RU0Z132qgaLCTyDTBRvq
	 pFwmH2kGKj2ivvwrNxUsJ/2S6S2dPzGXCcabafdfTs1G0d8sQ+U4Wy18ZkPCt/PU1Tyw5
	 NRtftOOlzqPZv+Y4YrFTjS8CpyflOrMG9teGRlNnTDsX9wOvAvoDCE1vYSdxVG0oI/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PLJjPyD/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4930D606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 08:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLJjPyD/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C77361F00A07;
	Mon,  7 Dec 2026 08:42:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632947;
	bh=vWTMbYSbxZNvvWFHx7BaBcsm+WYhh0ahKLWNNzLuxJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PLJjPyD/TBUvqP6eoSJDV4rhlj7Zbro/Dr9WNXZlNQyKcmPGflLqNf4rf7DFGfp5P
	 lmngdiFGpQvzibBS8tTTWVesiT9pBVekSdw2J3HNnwUsrw61aOO9AOx0mMVily7S+U
	 5fykwsyjE1kjBJY4g2/sSXd5YC7molNEpTF63fAOPEN5MjpGafCG1Kjq8wTVsi+1//
	 e9CuVr6R3atjBrnr0UCt2HrihnA7WrnNz4B6IPMhl99VNNBBSDXLwKBkmn9A3ropYC
	 0E6Cjbr0TA6FjWzZYxUscZZuUuG92ayZexq3HI1tbHxXhWvjlHpE7+qAI7RqtE2WxJ
	 XoaMkYKnTNbiw==
Message-ID: <sashiko-outbox-253600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: microsoft: disable ff_worker on device removal
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bin Luo" <luob87709@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261207082347.529-1-luob87709@gmail.com>
References: <20261207082347.529-1-luob87709@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:42:27 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: microsoft: disable_work_sync() in ms_probe() runs after
  transport stop
- [Low] HID: microsoft: Fixes trailer cites 73c5b254c365 instead of
  1cfc77a64b71
- [Low] HID: microsoft: commit message cites nonexistent function
  ml_ff_flush()
--

commit 72dc7ce89bee7a84bbf631c987fbcfecb289b84a
Author: Bin Luo <luob87709@gmail.com>

> HID: microsoft: disable ff_worker on device removal
>
> For Xbox One S and other MS_QUIRK_FF controllers, ms_play_effect()
> schedules ms->ff_worker on system_wq to send XB1S force-feedback output
> reports via hid_hw_output_report(), referencing ms->hdev and
> ms->output_report_dmabuf (both managed by devres on hdev->dev).
>
> However, ms_remove() only calls hid_hw_stop(hdev) and never cancels or
> disables ms->ff_worker. Even worse, hid_hw_stop() unregisters the input
> device, causing ff-memless (ml_ff_flush()) to invoke ms_play_effect()
> to stop active rumble effects and re-schedule ms->ff_worker right during
> teardown. Once ms_remove() returns, devres frees ms->output_report_dmabuf
> and struct ms_data while ms->ff_worker may still be pending or running,
> leading to a use-after-free in ms_ff_worker().

[Severity: Low]
There is no ml_ff_flush() in drivers/input/.  The teardown flush goes
through input_ff_flush() -> erase_effect() -> ml_ff_playback() ->
ml_play_effects() -> ms_play_effect().

> Initialize ms->hdev and ms->ff_worker unconditionally in ms_probe(),
> and call disable_work_sync(&ms->ff_worker) in ms_remove() before
> hid_hw_stop() (as well as on the hid_hw_start() failure path in
> ms_probe()) so any in-flight worker finishes while the transport is
> still live and subsequent ms_play_effect() calls during hid_hw_stop()
> cannot re-queue it.
>
> Tested in QEMU KVM with KASAN, LOCKDEP, and DEBUG_OBJECTS_WORK enabled
> using a virtual Bluetooth Xbox One S controller (0005:045E:02FD) via
> /dev/uhid: 15 cycles verifying UHID_OUTPUT FF report ID 3 delivery and
> magnitudes, plus 15 cycles destroying the UHID device while FF_RUMBLE
> effects and evdev handles are active, all passing with zero KASAN,
> ODEBUG, or Lockdep warnings.
>
> Fixes: 73c5b254c365 ("HID: microsoft: Add rumble support for Xbox One S c=
ontroller")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

[Severity: Low]
Should this Fixes tag cite 1cfc77a64b71 ("HID: microsoft: move FF
initialization to .input_configured()") instead?

Commit 73c5b254c365 ("HID: microsoft: Add rumble support for Xbox One S
controller") cancelled ms->ff_worker in ms_remove_ff() from ms_remove()
and initialized FF after hid_hw_start().  It was 1cfc77a64b71 ("HID:
microsoft: move FF initialization to .input_configured()") that removed
ms_remove_ff() and introduced ms_input_configured(), so pointing stable
backports at the earlier commit targets trees without
ms_input_configured().

> diff --git a/drivers/hid/hid-microsoft.c b/drivers/hid/hid-microsoft.c
> index 226733718c488..38cbd95c68193 100644
> --- a/drivers/hid/hid-microsoft.c
> +++ b/drivers/hid/hid-microsoft.c

[ ... ]

> @@ -375,14 +374,19 @@ static int ms_probe(struct hid_device *hdev, const =
struct hid_device_id *id)
>  	ret =3D hid_hw_start(hdev, HID_CONNECT_DEFAULT | ((quirks & MS_HIDINPUT=
) ?
>  				HID_CONNECT_HIDINPUT_FORCE : 0));
>  	if (ret) {
> +		disable_work_sync(&ms->ff_worker);
>  		hid_err(hdev, "hw start failed\n");
>  		return ret;
>  	}

[Severity: Medium]
Can ms_ff_worker() still race with transport teardown on this error path?

hid_hw_start() calls hdev->ll_driver->stop(hdev) when hid_connect() fails,
before returning to ms_probe().

For a multi-input USB device bound via new_id with MS_SURFACE_DIAL |
MS_QUIRK_FF, the first hid_input exposes EV_FF.  If a later
input_register_device() fails, hidinput_connect() unwinds through
input_ff_flush() -> ms_play_effect() before usbhid_stop() runs:

CPU0                                kworker
ms_probe()
  hid_hw_start()
    hid_connect()
      hidinput_connect()
        ... -> ms_play_effect()
          schedule_work(...)
      /* hid_connect() fails */
    usbhid_stop()
                                    ms_ff_worker()
                                      usbhid_output_report()
                                        if (!usbhid->urbout)
      usb_free_urb(usbhid->urbout)
      usbhid->urbout =3D NULL
                                        usbhid->urbout->pipe
                                          <-- use-after-free
  disable_work_sync(&ms->ff_worker)

usbhid_output_report() reads usbhid->urbout->pipe without usbhid->mutex or
an URB reference, causing a use-after-free or NULL pointer dereference.
Splitting hid_hw_start(hdev, 0) and hid_connect() in ms_probe() would let
the error path call disable_work_sync(&ms->ff_worker) before hid_hw_stop().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207082347.529-=
1-luob87709@gmail.com?part=3D1
