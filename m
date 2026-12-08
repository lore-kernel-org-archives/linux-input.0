Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747311;
	b=Ja8fgU07hgw0n7i7Ak5rkQ8oX0f4WLEI3siYplFhDbaHKtcYo3FtDzelGwPYpODACwvp
	 MIhbR6o3Q5l9I3+s1gJ8gS6YD1l9/pFa1fzJF7bBz5tDE6goBqdfMIa6SBymcsQdqnArv
	 +gWi2kTvQAC6rNkuImQahhfSF7RlD6KVlb0RD9vF54rzWEtZkrwC8SRUzGh0vP1sNxysf
	 ZIPwRMal599TvL23thEr9uI8OTk3OUis9x3AxFJHyrgWvB1+7QoDg7e6yFl9C7ux0W6lv
	 wnJfIVUAJv2/zGFNRu04uFVA+B36fcmBnf8S4VYMi12VE8yCidzsKGfg4tsnyzV7M0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747311;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SBJRVEy9r93BukOnkJWip30B7/YguYRSj9N1w80Dzao=;
	b=Y/UW+TA87XqvIYa3SJ41kdaUw6QfGD0y1iYrcQyiLNMfjLACmAeGRU22u0AsqHbQ06dn
	 cd4PznyofoQijFat2Z1XIJe2UeEICVUZvDkiXX2vjKDSQlZdXd+7K1+HPUNHxrQkBIJDH
	 oOvSBKEAC5STnUOZdXYHlR6NhLsgV9bcx7ad3VHdG0vE4pEf2uog30h4U+zLZ2Lh5Pp2s
	 3dw6pHkCuzRXnru6GaKBI5vtZv7fPQIsW89BQcacDn6VUpdLbjm4pDuE3n5zLO+v4DWiA
	 5WKGelX6xo3ihFhcXR4+Q7mMW8HJrcqDKQPJZVGjhX9TRihhY4B0uPJSjYBu0GMVKqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrRlVLcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60675606A335;
	Tue,  8 Dec 2026 16:28:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrRlVLcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFDD71F00A04;
	Tue,  8 Dec 2026 16:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747311;
	bh=SBJRVEy9r93BukOnkJWip30B7/YguYRSj9N1w80Dzao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KrRlVLcEbU2eAXSWh/9tmSo5OvXhuUyr6ZyFr7EL34UQ28ZkDBlDLgQnhI0s6BokI
	 rmAfhgvDhZr7cl0uee1gbTsiy4qybDEy7kthI1+msZSoENcXKu4K1jao29E4eQ8xVj
	 QiCYVdZlIIHh36DAEJPHTeDAjKERmdORP78dsh2tZVizsDVHFlDT/3KSOfG2wzNSYz
	 0igwFyhtTM/lKKVhY21vkHlalSo/BSd4z6VTBUU79hsZyu3rVnuoSl9cjCRH57BbKP
	 0WeoefoD1zdLfWEVavdbFcNQJNRCydCPMPmV4WH/HSJuWq+BCcbR7nMXICYdEysbb8
	 G/qWPfQZRCAbA==
Message-ID: <sashiko-outbox-257025@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/19] Bluetooth: btusb: Fix MediaTek ISO claim locking
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org, linux-sound@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261208-usb-fixes-v1-2-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
 <20261208-usb-fixes-v1-2-61674379a6f3@nvidia.com>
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
Date: Tue, 08 Dec 2026 16:28:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Bluetooth: btusb: 5x retry of usb_lock_device_for_reset()
  stalls disconnect
--

commit 3736cc3a1017867369b7c179c63e31de00452235
Author: Leon Romanovsky <leon@kernel.org>

Bluetooth: btusb: Fix MediaTek ISO claim locking

This commit updates btusb_mtk_claim_iso_intf() to resume the interface and
acquire the parent USB device lock with usb_lock_device_for_reset() before
claiming the MediaTek ISO interface, propagating resume and lock failures
to btusb_mtk_setup().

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

> +	err =3D usb_autopm_get_interface(data->intf);
> +	if (err)
> +		return err;
> +
> +	/* Disconnect may hold the parent lock while waiting for this work. */
> +	for (i =3D 0; i < BTUSB_MTK_ISO_LOCK_TRIES; i++) {
> +		err =3D usb_lock_device_for_reset(data->udev, data->intf);
> +		if (err !=3D -EBUSY)
> +			break;
> +	}
> +	if (err)
> +		goto put_interface;

[Severity: Medium]
Can this retry loop stall btusb_disconnect() for 5 seconds during module
unload?

usb_lock_device_for_reset() already polls for one second and returns
-EBUSY as a deadlock bailout, aborting early only if udev is detached or
the passed interface is unbinding.  On rmmod btusb, driver_detach()
unbinds interfaces in reverse order, so data->isoc detaches first:

CPU0 (rmmod btusb)                CPU1 (hci_power_on)
driver_detach() [data->isoc]
  lock(&data->udev->dev.mutex)
  isoc->condition =3D UNBINDING
  btusb_disconnect(data->isoc)
    hci_unregister_dev(hdev)
      set HCI_UNREGISTER
      disable_work_sync(power_on)
                                  btusb_mtk_claim_iso_intf()
                                    for (i =3D 0; i < 5; i++)
                                      usb_lock_device_for_reset(...)
                                        <-- 5x 1s -EBUSY stall
    usb_driver_release_interface(
      &btusb_driver, data->intf)

Because data->intf->condition remains USB_INTERFACE_BOUND until after
hci_unregister_dev() returns, all five retries time out, stalling
btusb_disconnect(), data->udev->dev.mutex, and hdev->req_workqueue for 5
seconds.

Checking HCI_UNREGISTER between attempts or avoiding retries around
usb_lock_device_for_reset() would avoid multiplying the bailout timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-fixes-=
v1-0-61674379a6f3@nvidia.com?part=3D2
