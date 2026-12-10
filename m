Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935881;
	b=mhMqm/D1sMedijtbwLSPcrI+W42JWEPUiL1K9Tm10lBJvDYDODIgNL9EODYaOg6GWP/b
	 4wCD/pTo4tD2khwUXnpgJq7Z4JGQaA3SQOtiH189FdgDRGgqSRU4XPOX91gbsCIxNcYXJ
	 d5vbB7Uq43qjg5gzByLwUnCaTQ6H0Auxc9FYQPvunME4uOF9pCDe11271q295nHm4+Ovz
	 IlCdmpNQACfIaxnQnKUm5FFOGNLoJQg+dFNxMB/pdyKg+LinjZYILkV73C6IT0Da/8IbN
	 /3a34MfiOcuK0qaD5dj46rp5Wcn+0MqqzchpA1O1KqhQtohWF94GBBv6c/m5AYvlGoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935881;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Li84b2DPPSfBWte8/qSfehyCgHB4QVUhBQfcDREBLIA=;
	b=rxXE7qAngdO/m3rReFsWEblhcryLxMq6qyHkrlqOd5QYCh4Gyx6eGlaJFbTyx7VJTtLd
	 poHytl8gTN1d8qqjRo/mm6rjDsERra7SzCOHzhFkcdxhX4DkqGbuTyhULarsAZspkoVny
	 BVIrR7twLmBpwL5epBUB4HaB9fx7CffAsF8UsqpEwD+zhSk2LGLp0GYU9vx7doCFW8cbt
	 u16yi1NmtKtbKCkodg82NwIopNSpKCmlpYcZivYQyd4Ud0z9WRJoOFPKEiUoq6c4/i/uv
	 dngw08gnRoqIUcmsIF0M8Tz+WQOXej6Vf0mLqoVdrm6wmKi3mWcANaCyg1jb71W292w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMJ1HhTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046B7606A31A
	for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 20:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cMJ1HhTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AB2A1F0092B;
	Thu, 10 Dec 2026 20:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935880;
	bh=Li84b2DPPSfBWte8/qSfehyCgHB4QVUhBQfcDREBLIA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cMJ1HhTUAC/P8Mfxpuoljh48ZkGHc6SStyt36vKj4UOlXpZtNpk4pYuxPZtB5D00K
	 pAvQTsMW2sYNjMywu4DLZ4tN5RfQU4YYwYbjsHPcCev8RKFWLLPCnR0+AQ5SYs8QdF
	 jer5jrx1L9YLXg24v0PKXheGs5n/kyAqgVG4oyoT+BjFLtrYW8bFVFXhmq/G0paihc
	 88co+jVGrRQUinAnR5NPMEgH6zhi0+0WXwpiMe6nbXNHWYo1+25weUP60dG/c8CGO0
	 VKEHVcLXWOFG3FW4rWID6R79TxZJnvb7q4+EcOP4OsnNt8Wyr76YVxiR6ACxob7OEH
	 7i2tz0ru24LaQ==
Message-ID: <sashiko-outbox-262058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RESEND v2 08/10] HID: wacom: Stop HID hardware before
 releasing resources on mode change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-input@vger.kernel.org
Cc: dmitry.torokhov@gmail.com
In-Reply-To: <20261210201714.3623433-9-lee@kernel.org>
References: <20261210201714.3623433-1-lee@kernel.org>
 <20261210201714.3623433-9-lee@kernel.org>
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
Date: Thu, 10 Dec 2026 20:51:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] HID: wacom: hid_disconnect() UAF in wacom_mode_change_work()
--

commit 9e82b5dcf6dbaec3238473cd22299937f8d029de
Author: Lee Jones <lee@kernel.org>

HID: wacom: Stop HID hardware before releasing resources on mode change

This commit reorders wacom_mode_change_work() to call hid_hw_stop()
before wacom_release_resources() for both the pen and touch interfaces,
matching the teardown order in wacom_remove().

> diff --git a/drivers/hid/wacom_sys.c b/drivers/hid/wacom_sys.c
> index deed513bf5c0f..ee43465f285de 100644
> --- a/drivers/hid/wacom_sys.c
> +++ b/drivers/hid/wacom_sys.c
> @@ -2887,16 +2887,16 @@ static void wacom_mode_change_work(struct work_st=
ruct *work)
> =20
>  	if (pen) {
>  		wacom1 =3D hid_get_drvdata(pen);
> -		wacom_release_resources(wacom1);
>  		hid_hw_stop(wacom1->hdev);
> +		wacom_release_resources(wacom1);
>  		wacom1->wacom_wac.has_mode_change =3D true;
>  		wacom1->wacom_wac.is_direct_mode =3D is_direct;
>  	}
> =20
>  	if (touch) {
>  		wacom2 =3D hid_get_drvdata(touch);
> -		wacom_release_resources(wacom2);
>  		hid_hw_stop(wacom2->hdev);
> +		wacom_release_resources(wacom2);
>  		wacom2->wacom_wac.has_mode_change =3D true;
>  		wacom2->wacom_wac.is_direct_mode =3D is_direct;
>  	}

[Severity: High]
Can calling hid_hw_stop() before wacom_release_resources() cause a
use-after-free on struct hidraw when a mode change races with an active
USB input report?

Previously, wacom_release_resources() unregistered the input devices
first, so wacom_close() -> usbhid_close() killed the interrupt-IN URB
before hid_hw_stop() ran.  With the new order, the input devices stay
open and URBs remain active when hid_hw_stop() runs.

Unlike wacom_remove(), wacom_mode_change_work() does not hold
hdev->driver_input_lock, and hdev->io_started is false because wacom
never calls hid_device_io_start().  hid_hw_stop() therefore skips
hid_device_io_stop() and runs hid_disconnect() before ll_driver->stop().

When /dev/hidrawX is not open, hidraw_disconnect() frees struct hidraw
immediately without clearing hdev->hidraw, while a concurrent URB
completion can still acquire driver_input_lock:

CPU0 (kworker)                CPU1 (URB completion)
wacom_mode_change_work()
  hid_hw_stop(hdev)
    hid_disconnect(hdev)
      hidraw_disconnect()
        drop_ref()
          kfree(hidraw)
                              hid_irq_in()
                                __hid_input_report()
                                  down_trylock(&driver_input_lock)
                                  hid_report_raw_event()
                                    hidraw_report_event()
                                      spin_lock_irqsave(&dev->list_lock)
                                        <-- use-after-free
    ll_driver->stop(hdev)

This corrupts memory or crashes in interrupt context.  Similarly,
hid_bpf_disconnect_device() frees hdev->bpf.device_data before URBs
stop, racing with dispatch_hid_bpf_device_event().

Note that taking down(&hdev->driver_input_lock) directly in
wacom_mode_change_work() would deadlock with hid_device_remove() ->
wacom_remove() -> cancel_work_sync(&wacom->mode_change_work), so the
transport needs to be quiesced without introducing that lock inversion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201714.3623=
433-1-lee@kernel.org?part=3D8
