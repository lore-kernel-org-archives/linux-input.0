Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969772;
	b=BkQaWLeOp2p/JiyriJTavpQ95g75gwvz1bSVViAwuzVhyohOIixzhcMbS70mo8Srr3DE
	 cPpwNzdS/dXcCiR3pV3byLoIhXwUEXKOwcoKv3fWiCZmLWaSQTdR94wMi/Tj/GBygMU8y
	 AXR/BcXq6bTOXovyZKrNuS9GyYG1zUL5BD86a1TubCzC1DuRGGVJNHkFp8vj8gwA49gZ9
	 2yZP6xK2IG1t0EAjoxGxYm0xwb4qwt0yY+AOa/QwqfBhpZVtBlqByE6KkQ7YHjwhyuZpI
	 E7qoA3QJqrG0tyzha13eLMreTEa2ljOExptiCWXt5BakpUDQxCzeyW1koCl8RruIbWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y6KuR+gk5L9z6gQtMV5UvpZhMBWl8VZzxmuySiLltnw=;
	b=rMB3HnP+vz3hj/uvz8QbUhVbH6Bqq3QKSSERfTVriR7o8QQCGDBL3S2TBxHph71mxPyC
	 KJFnwO9Jmbs3SZeJvzc8qkXnQJFPiq2IAePh6+mRe319qPLsfURuOaQ1WvOQnk1P3/a5L
	 YAYEQp5vxgKld04EV0DDptslXmn9rQPsVLEok61NBP9aGnjlDcwKMrBCAEXYIr/8fm1UP
	 84gIGT1TBc6vlr1+0pqG0Z41/Cm913As2Q2SAukRuDrMMWi1zjRk4MjP4yz/mZlmWi2cK
	 +YG2xApgOec7eyynfWY4ATF0ciIpQKE+0pQvT3TbTkWWR0fkDJd820e/i2fuloqiyvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJv0cPrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E0E606A337;
	Tue, 22 Dec 2026 20:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gJv0cPrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA351F000DB;
	Tue, 22 Dec 2026 20:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969772;
	bh=Y6KuR+gk5L9z6gQtMV5UvpZhMBWl8VZzxmuySiLltnw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gJv0cPrQ6ygDmcUJVGY0HOKn/tEhOuFYH2y8WyhkrtIYHf93zlTgiOXv0uagzsFpc
	 rv5dgxbyOulYRjRNs3HQiql1wOZTiw58s8sYwLwOQiCOMrHlhAO2Fmu00tHb9EKLId
	 KZCbjXz7lk+XTOih00o98kXxL4dMGEeRB8X1GpAj32KZ1yxkm3BA7WYzuOl3va/MJe
	 8rHS1Ecy40OhxfmzXChmc6CD68dM78pS8SyaJETMnXzt9DRltr0QIPygHa+Fhbv6lv
	 BpqlFxoiG/FhglVe3W/wZaWd+j/e09wEFRnehtDU5GX5CF/BLcu7rw8W2aYdx8jjPi
	 Gu9BtNQBqwStQ==
Message-ID: <sashiko-outbox-284907@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 17/20] HID: bpf: allocate the device event buffer when
 the device starts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Benjamin Tissoires" <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org, bpf@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-17-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
 <20261222-wip-hid-bpf-fixes-v1-17-dae7bfb60e48@kernel.org>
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
Date: Tue, 22 Dec 2026 20:02:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] hid: bpf: UAF on device_data freed in hid_bpf_stop_device()
  before io_stop
- [Medium] HID: bpf: late event buffer alloc skips device_event progs in
  hid_connect()
- [Medium] HID: bpf: hid_hw_start() failure after hid_connect() causes
  UAF in drivers
--

commit 908a2f01ba163e06fd8043de3277ca603fd34912
Author: Benjamin Tissoires <bentiss@kernel.org>

HID: bpf: allocate the device event buffer when the device starts

This commit moves allocation of the HID-BPF device event buffer from
hid_connect() to hid_bpf_start_device(), and moves freeing it from
hid_disconnect() to hid_bpf_stop_device().

> diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf=
_dispatch.c
> index 95ef35b3e55f6..56e3825931dd7 100644
> --- a/drivers/hid/bpf/hid_bpf_dispatch.c
> +++ b/drivers/hid/bpf/hid_bpf_dispatch.c

[ ... ]

> @@ -688,16 +684,12 @@ void hid_bpf_stop_device(struct hid_device *hdev)
> =20
>  	WRITE_ONCE(hdev->bpf.started, false);
>  	synchronize_srcu(&hdev->bpf.srcu);
> -}
> -EXPORT_SYMBOL_GPL(hid_bpf_stop_device);
> =20
> -void hid_bpf_disconnect_device(struct hid_device *hdev)
> -{
>  	kfree(hdev->bpf.device_data);
>  	hdev->bpf.device_data =3D NULL;
>  	hdev->bpf.allocated_data =3D 0;
>  }
> -EXPORT_SYMBOL_GPL(hid_bpf_disconnect_device);
> +EXPORT_SYMBOL_GPL(hid_bpf_stop_device);

[Severity: Medium]
Can freeing hdev->bpf.device_data here cause a use-after-free while input
reports are still in flight?

hid_hw_stop() calls hid_bpf_stop_device() before hid_device_io_stop()
re-acquires driver_input_lock and before ll_driver->stop() halts hardware
reports.  When hid_hw_stop() runs without driver_input_lock (for example
during sensor_hub_probe() error unwind after hid_time_probe() enabled I/O),
a concurrent report can still use device_data:

CPU0                                    CPU1
hid_hw_stop()
  hid_bpf_stop_device()
    WRITE_ONCE(bpf.started, false)
    synchronize_srcu(&bpf.srcu)
                                        hid_input_report()
                                          __hid_input_report()
                                            dispatch_hid_bpf_device_event()
                                              srcu_read_lock(&bpf.srcu)
                                              load bpf.device_data
    kfree(bpf.device_data)
                                              memset(device_data, ...)
                                                <-- use-after-free
    bpf.device_data =3D NULL

dispatch_hid_bpf_device_event() does not check hdev->bpf.started, and
hid_bpf_stop_device() frees device_data before clearing the pointer without
a second grace period.  In addition, dispatch_hid_bpf_device_event() returns
device_data to __hid_input_report() after dropping SRCU, so
hid_report_raw_event() can also dereference freed memory.

A later patch in this series, commit "HID: bpf: protect the device event
buffer with hdev->bpf.srcu", fixes this, so ordering that change before this
one (or squashing them) would avoid breaking bisectability and standalone
backports.

> diff --git a/drivers/hid/hid-core.c b/drivers/hid/hid-core.c
> index 6caf0dcbc7d14..cab1c7d6b0968 100644
> --- a/drivers/hid/hid-core.c
> +++ b/drivers/hid/hid-core.c
> @@ -2308,10 +2308,6 @@ int hid_connect(struct hid_device *hdev, unsigned =
int connect_mask)
>  	int len;
>  	int ret;
> =20
> -	ret =3D hid_bpf_connect_device(hdev);
> -	if (ret)
> -		return ret;
> -
>  	if (hdev->quirks & HID_QUIRK_HIDDEV_FORCE)
>  		connect_mask |=3D (HID_CONNECT_HIDDEV_FORCE | HID_CONNECT_HIDDEV);
>  	if (hdev->quirks & HID_QUIRK_HIDINPUT_FORCE)

[Severity: Medium]
Does moving the buffer allocation out of hid_connect() skip attached
hid_device_event BPF programs for reports received during hid_connect()?

Drivers that call hid_device_io_start() inside hidinput_connect() callbacks,
such as hid_haptic_feature_mapping() requesting a feature report, now
process incoming reports while hdev->bpf.device_data is still NULL.
dispatch_hid_bpf_device_event() returns early when device_data is NULL,
silently bypassing already-attached hid_device_event programs during probe
or reprobe.

[ ... ]

> @@ -2442,7 +2436,11 @@ int hid_hw_start(struct hid_device *hdev, unsigned=
 int connect_mask)
>  		}
>  	}
> =20
> -	hid_bpf_start_device(hdev);
> +	error =3D hid_bpf_start_device(hdev);
> +	if (error) {
> +		hid_hw_stop(hdev);
> +		return error;
> +	}
> =20
>  	return 0;
>  }

[Severity: Medium]
Could failing hid_hw_start() after hid_connect() succeeds leave
driver-private state registered and cause a use-after-free?

Previously, once hidinput_connect() and the driver's input_configured()
callback succeeded, hid_hw_start() could not return an error.  Now an
allocation failure in hid_bpf_start_device() makes probe() fail after
hid_connect(), so remove() never runs and __hid_device_probe() releases
devres and clears hdev->driver.

For example, rmi_input_configured() registers devm-allocated &data->xport on
the RMI4 bus, and rmi_probe() returns directly on hid_hw_start() failure
because unregistration only happens in rmi_remove().  Once
devres_release_group() frees data, &data->xport stays registered on the RMI4
bus, causing a use-after-free.

Similarly, alps_input_configured() registers a standalone data->input2
device that is only unregistered in alps_remove(), and opening it later
calls hid_hw_open() with hdev->driver set to NULL.

Allocating the event buffer before hid_connect() and freeing it if
hid_connect() fails would avoid both this post-connect failure path and
skipping BPF programs during hid_connect().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-wip-hid-bp=
f-fixes-v1-0-dae7bfb60e48@kernel.org?part=3D17
