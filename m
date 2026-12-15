Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364353;
	b=vxX8VWXzpLAjFER7diPioQWeNjEPMygAM9C/AxKN7AuU0/djaq7elMYCl6LQr1ApwfM+
	 2XjEroXHOy5fGyoUbua+mcfx7tvtXZJe3LqhFFbFKoeuuQ+nAx78mawYabIqKt2N/Z24F
	 rIQQD5+W/HNKDkZEA3+jfRjX+a3CWoG2s9M6vhSaFmaoXyxL/PKmqs0yseHLttJJNpggf
	 gDH4ANwHrFj4RwtZNWim63CDhJFhlwN57IDiTEnNZeNKzGtbVPFfI2YnOUNRx/DOM+cxJ
	 css2XnAA4dyfd3g7G/R27butOcb9ICV44mFrPtqdQ2eYLgxGDgzkJ2xLKTfMZenaDBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364353;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2/UyqL+tkVDPbtrsOu6BuWQw5HYnVxbbpczPkfQTxN8=;
	b=yhk6ACE1/SOh1PSLtG7TLYOUxt43sF2H7cbxdkmJE8+2/mNy9L0iIZBBGP3+h/JcRV5m
	 aH8zAYL7is7B2CrNA2/CLQoH7eDOcob2rR9ThzuHwsZg+YUaaNt0IVfd8LWdH3W1reeYj
	 348vuZpe/ft12WeXXv/QNpbkR7deFRSFwxkPZ0/yogjxFWWw/atngv4v859MH29uWEfCE
	 r+Ms1ZyPYAuLwYXHGtx5+Xa7oPM0g3HArZ3jv4JK74+cgeswPL4R4gJ56ClDGJkAim1Nf
	 XzAccaoK3sPL8dOK7bY0HDeuTaBguoDl2x8z5qCevJErjybHaOJc7YeBqec285bU8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNdjIykl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7926606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 19:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNdjIykl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75A5B1F00936;
	Tue, 15 Dec 2026 19:52:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364353;
	bh=2/UyqL+tkVDPbtrsOu6BuWQw5HYnVxbbpczPkfQTxN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SNdjIyklM/I5VTMqmHyxYPtc7yZFa8+kzZfMmbI7n4VpqrVZwMIyQokd6eDA36kzd
	 vZvF3MDcQeoAXsK/JKoFI0RZQjMggWB32F8KoiH+TzS40LEEFNpuLsnKJkA1uU98fM
	 IphW8zwLQ1Y8IXA7O8eAfJaG+qyRfhPedgmJMMQ7MX1T1XTpkdzOgSuF9uH1V6urw9
	 antBMQSaJVzHdopMOep2MwMrP49Vgvxautn4T/Whd4oy8SEPA1KvkdSq0GVtsRCbLk
	 uDTqkM7/3DGRdvg+jjyTY8bBtjwYeWe01vC090cjDEsw7KW5nd+AjLOS6A/USg5qx8
	 2ZieKefuANB0A==
Message-ID: <sashiko-outbox-271386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] HID: hp: Pause polling across suspend and resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sofia Schneider" <sofia@schn.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215193546.134076-4-sofia@schn.dev>
References: <20261215193546.134076-1-sofia@schn.dev>
 <20261215193546.134076-4-sofia@schn.dev>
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
Date: Tue, 15 Dec 2026 19:52:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: hp: UAF of drvdata in hp_suspend()/hp_resume() racing
  with unbind
- [Medium] HID: hp: NULL drvdata dereference in hp_raw_event() during
  hp_probe()
--

commit d7187a993f054e0e919e83ed0cedb799102b4b68
Author: Sofia Schneider <sofia@schn.dev>

HID: hp: Pause polling across suspend and resume

This commit adds suspend, resume, and reset_resume callbacks to pause and
restart battery polling across power management transitions, moves
hid_set_drvdata() after hid_hw_open(), and switches hp_remove() to disable
its work items.

> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
> index 01733e5c95edb..2cba397f899be 100644
> --- a/drivers/hid/hid-hp.c
> +++ b/drivers/hid/hid-hp.c

[ ... ]

> @@ -282,7 +283,6 @@ static int hp_probe(struct hid_device *hdev, const st=
ruct hid_device_id *id)
>  	drvdata->is_charging =3D false;
>  	drvdata->battery_level =3D 100;
>  	spin_lock_init(&drvdata->lock);
> -	hid_set_drvdata(hdev, drvdata);
> =20
>  	drvdata->battery_desc.type =3D POWER_SUPPLY_TYPE_BATTERY;
>  	drvdata->battery_desc.properties =3D hp_headset_battery_props;
> @@ -317,6 +317,8 @@ static int hp_probe(struct hid_device *hdev, const st=
ruct hid_device_id *id)
>  		goto err_stop_hw;
>  	}
> =20
> +	hid_set_drvdata(hdev, drvdata);
> +
>  	schedule_delayed_work(&drvdata->poll_work, 0);
> =20
>  	return 0;

[Severity: Medium]
Can hp_raw_event() dereference a NULL drvdata during hp_probe() now that
hid_set_drvdata() is called after hid_hw_start()?

With CONFIG_HID_PID enabled, hid_hw_start() -> hidinput_connect() ->
hid_pidff_init_with_quirks() calls hid_device_io_start() (releasing
hdev->driver_input_lock) and submits GET_REPORT requests via
pidff_fetch_pool().

On a device advertising PID reports with report ID 0x66, URB completion in
hid_ctrl() invokes hp_raw_event() before hid_set_drvdata() runs.  Because
hp_raw_event() does not check drvdata, hp_headset_parse_*_event()
dereferences &drvdata->lock in interrupt context.

Guarding hp_raw_event() with if (!drvdata) as in hp_suspend() and
hp_resume() would avoid this.

> @@ -373,12 +375,12 @@ static void hp_remove(struct hid_device *hdev)
>  	struct power_supply *ps;
>  	unsigned long flags;
> =20
> -	cancel_delayed_work_sync(&drvdata->poll_work);
> +	disable_delayed_work_sync(&drvdata->poll_work);
> =20
>  	hid_hw_close(hdev);
>  	hid_hw_stop(hdev);
> =20
> -	cancel_work_sync(&drvdata->battery_work);
> +	disable_work_sync(&drvdata->battery_work);
> =20
>  	spin_lock_irqsave(&drvdata->lock, flags);
>  	ps =3D drvdata->battery;
> @@ -389,6 +391,30 @@ static void hp_remove(struct hid_device *hdev)
>  		power_supply_unregister(ps);
>  }
> =20
> +static int hp_suspend(struct hid_device *hdev, pm_message_t message)
> +{
> +	struct hp_headset_device *drvdata =3D hid_get_drvdata(hdev);
> +
> +	if (!drvdata)
> +		return 0;
> +
> +	cancel_delayed_work_sync(&drvdata->poll_work);
> +
> +	return 0;
> +}
> +
> +static int hp_resume(struct hid_device *hdev)
> +{
> +	struct hp_headset_device *drvdata =3D hid_get_drvdata(hdev);
> +
> +	if (!drvdata)
> +		return 0;
> +
> +	schedule_delayed_work(&drvdata->poll_work, 0);
> +
> +	return 0;
> +}

[Severity: Medium]
Can hp_suspend() or hp_resume() still use-after-free drvdata when racing
with driver unbind?

While disable_delayed_work_sync() in hp_remove() stops poll_work from
being re-queued while drvdata is alive, hid_driver_suspend() and
hid_driver_resume() in drivers/hid/hid-core.c do not hold
hdev->driver_input_lock or device_lock(&hdev->dev).

On unbind (such as sysfs unbind or rmmod hid_hp), hid_device_remove()
frees the devm-allocated drvdata via devres_release_group() before
clearing hdev->driver, and dev_set_drvdata(dev, NULL) runs even later in
device_unbind_cleanup():

CPU0 (unbind / rmmod)             CPU1 (USB runtime PM)
hid_device_remove()
  hp_remove()
    disable_delayed_work_sync()
  devres_release_group()
    /* frees drvdata */
                                  hid_driver_resume()
                                    hp_resume()
                                      drvdata =3D hid_get_drvdata(hdev)
                                      /* still non-NULL */
                                      schedule_delayed_work(&drvdata->...)
                                        <-- use-after-free
  hdev->driver =3D NULL
device_unbind_cleanup()
  dev_set_drvdata(dev, NULL)

The same use-after-free occurs if hp_suspend() or hp_resume() reads
drvdata just before devres_release_group() frees it and then accesses
&drvdata->poll_work, corrupting slab or workqueue memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215193546.1340=
76-1-sofia@schn.dev?part=3D3
