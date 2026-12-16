Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441378;
	b=AgMm6foWrsgePLs4nyAfrSpTqoZ9S/ge9e+rA0rqnUNjDtIFhQSaHHQs7MPGSlG0iV2n
	 KPxz86ODlzXs/lqqvN8tOqjqr4CbmBVGqPSgCYeC0vYuKLIs+IIV9c3jNMhFmkgR15dNR
	 wqd1ZQKpJMtnT/XbcBDYlLSiZfNCVe5KcyB+vfP8Rz+CxWgrl53eV9PT/Yvi2SwDhGctT
	 E9LICNUJ7UHEobrzJxyCk328snDdAmkz04lJWFSJhk/aL5gyu7cj4JdwAdQ+SI4xsrrLN
	 ayyqYcO2dfQ0L+kmCwYqSQqzmnDNT7x6NyzPejyHnZ/8fbNzY/TJCQiYkXCzIkXZcjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=fWEggbmiwnfp7BDK35xWRwY0LjkRB6yteTjP+wxWUaA=;
	b=RU8DF/osJ1QgS/wYH5y0YwBeKnBxCkU8yOTfKieItzUoPo0UF7GXfs1mkp2r+Nx7abyf
	 r0Xh8Gdjup+vVl0SNw9zeyxyZCBp5uV6XwLtxJR4lHNQJqsG1JFmrhoqUxNFhTnQf7dwe
	 BaoiEt0ojq73NzkRbZHamPgvqoQElCRf7laGTqIm2aN1kIJP51jARRFfAbyClgZwaBGA6
	 M0PSxA80VfHEMYsO2WXZicuZM9oJSmVMQPGKrMWk0jVrO/D5nEqfwWCaQ6YXioazqvRFl
	 wZgHzbk4ravSIkX81np9PWgaAnOq/XvUXtVYrkjtlLf4OPlb637HRQzKjCnP3YVJ43A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klPCDgWy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32C34606A320;
	Wed, 16 Dec 2026 17:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klPCDgWy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1F801F00936;
	Wed, 16 Dec 2026 17:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441378;
	bh=fWEggbmiwnfp7BDK35xWRwY0LjkRB6yteTjP+wxWUaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=klPCDgWyDYuIA3ew0mU+jUDlGvGfMEKUiZdropqkY4oGdYQrI+JtjNigz8B7LUpas
	 +FWju+vSWMO1zaQjWLBNdAGD64Rid5nz3Nld6JQeZb9eACgrHFhP/i4dh3ChI3a5Bm
	 hZRBQ1mXPx+M4H6wPiSKz3eTG8ypzNkBPUaBtK04y8UhnY3TaSjw7hWlarUg3ekqc3
	 7iCrH6tZRq3pCfgU5Ntz8qTVsgvuzt8tfxPLAaJxla4Ko6mNEL2uH3ZXy9C0QmNUWy
	 AKf0CEUso2MuEOqskb+qrD32mBaLFTT+WonJmBQ/zRb1ua2nz+HpPSUzHLtoG1Wt/N
	 LoS6wY+95eNNg==
Message-ID: <sashiko-outbox-273585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/19] Bluetooth: btusb: Fix MediaTek ISO claim
 locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261216-usb-fixes-v2-2-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
 <20261216-usb-fixes-v2-2-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:16:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Bluetooth: btusb: 5x retry of usb_lock_device_for_reset()
  stalls disconnect
--

commit 545f89ddb057e83e1921e44c5fe3d819d778e307
Author: Leon Romanovsky <leon@kernel.org>

Bluetooth: btusb: Fix MediaTek ISO claim locking

This commit resumes the USB interface and acquires the parent device lock
with bounded retries before claiming the MediaTek ISO interface in
btusb_mtk_claim_iso_intf(), propagating resume and lock failures to
btusb_mtk_setup().

> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_mai=
n.c
> index 95398e2ca098e..935db139176be 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -2995,40 +2995,54 @@ static int btusb_recv_event_realtek(struct hci_de=
v *hdev, struct sk_buff *skb)
>  	return hci_recv_frame(hdev, skb);
>  }
> =20
> -static void btusb_mtk_claim_iso_intf(struct btusb_data *data)
> +#define BTUSB_MTK_ISO_LOCK_TRIES	5
> +static int btusb_mtk_claim_iso_intf(struct btusb_data *data)

[ ... ]

> +	/* Disconnect may hold the parent lock while waiting for this work. */
> +	for (i =3D 0; i < BTUSB_MTK_ISO_LOCK_TRIES; i++) {
> +		err =3D usb_lock_device_for_reset(data->udev, data->intf);
> +		if (err !=3D -EBUSY)
> +			break;
> +	}
> +	if (err)
> +		goto put_interface;

[Severity: Medium]
Can this retry loop turn a disconnect into a 5-second stall when teardown
starts from data->isoc?

usb_lock_device_for_reset() already polls for a full second (HZ) before
returning -EBUSY, and only exits early when udev->state changes or the
passed interface (data->intf) begins unbinding.

On rmmod btusb, driver_detach() unbinds data->isoc before data->intf while
holding data->udev->dev.mutex.  usb_unbind_interface() only marks
data->isoc->condition as USB_INTERFACE_UNBINDING, so data->intf remains
USB_INTERFACE_BOUND while btusb_disconnect() waits for btusb_mtk_setup():

rmmod btusb                       hci_power_on work
-----------                       -----------------
driver_detach(data->isoc)
  lock(&udev->dev.mutex)
  isoc->condition =3D UNBINDING
  btusb_disconnect(data->isoc)
    hci_unregister_dev(hdev)
      set HCI_UNREGISTER
      disable_work_sync(power_on)
                                  btusb_mtk_setup()
                                    btusb_mtk_claim_iso_intf()
                                      usb_lock_device_for_reset(
                                        udev, data->intf)
                                      <-- retries 5x, 1s each (-EBUSY)

Because the loop retries -EBUSY five times without checking HCI_UNREGISTER,
all five attempts time out, stalling btusb_disconnect() and holding
data->udev->dev.mutex (blocking sibling interfaces such as Wi-Fi on
MediaTek combo chips) for 5 seconds.

Dropping the retry loop since usb_lock_device_for_reset() already waits a
second, or checking hci_dev_test_flag(data->hdev, HCI_UNREGISTER) before
retrying, would avoid multiplying the timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com?part=3D2
