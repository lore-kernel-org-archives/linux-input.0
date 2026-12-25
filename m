Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190907;
	b=dK+Fx/sFNspIxp9YvRVOaR2xNL45fX6WN0Pi2N0+LVFF/ybyW0/EBgLYZeiWHgGc4+W9
	 InWPYmst6ji3ZsdbGQgNxuTnlLG/34RpTMuNgYNsHkYLxYusizbExiAWNFbhH/lVcKj8s
	 Y1NHK9rf2VmNfpMLXnyWiEUI4OeJT277Hn3sXvkCFEX+Noji/0veLXdAKZ616jsWQD6uB
	 sSjZ+JWUJlXQuyKBS3y8yx8jNSeciCw/ipY4/SOtbYe4wGc1WUPDb9SNYCwsFRU6VW8Zq
	 y/smqiYbokN6V35aRO4you3mrTjJZB1o/lciEPiwybbYmkK+wJEEh+PPvFvJvk1grgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190907;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=u21iwCncWtM37vzkQh8RiH/5RJsq1xGuU8vJ9FljP+M=;
	b=N1adQnnfYULWIlZ8sw717MPkVdpq7q+uvBomG1vHOW6qoNrzXXaBALa84atcNSJaqYEJ
	 b8j49zP0yt+w7tQFKi0jnnGJ6o5a/3omNo++TzHHUvQFcuLRUK5NDL4hmSY/hX/jCDbtk
	 rRL37exbbNlV2IJkFGH39rJrEwMnbwtrHogtNP6h6g/8c3gVPBV7VlCLPq9pXuwiQfggL
	 V0ikEpek+LPppwOsmgqRkPnGnVpLS+oLiA72tefY4/o818MEtYiHma8SZAaazLnIGc8g/
	 t9psk6Je1efd+33JiiFH4JYMNuKtPvzQEKMslR4KyeuGNOBCH86TeChMWYC9lKBSJqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=FQElIHHf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097D9606A31A;
	Fri, 25 Dec 2026 09:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=FQElIHHf
ARC-Seal: i=1; a=rsa-sha256; t=1798190898; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CYifE4hFdANO0lEZRDZo9yQxCu771ng463n9tRNUgrYwQQQbSuMF+I2rQ+6D4HB3D9YPaPXWn+5sY+J9C4RtI0RnF1YS+PmRbRwrSJjndfHTWkRR9Wkvo/izjWZzFcLjkn6oZNgo0vEGgQ6QRxnWmHr1WJEKviIxbJ0t5Gmb7Yo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798190898; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=u21iwCncWtM37vzkQh8RiH/5RJsq1xGuU8vJ9FljP+M=; 
	b=FO3LYaI+uwEqommwbIQYp2aOSS3w/026TcxQuF8u867UfxSv1PA5CQWcqu28j+Q3X6Rqbz1QDIhUSuOvvscqSbc34D7gV9xjttIT53CbwuE6ZtVEvb6MhWi2LWLw+s2xPecRapPtIiyrt/qwxJ/ALBhkhjULmyOtgCfw4JvJMfU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=FQElIHHfNTexIOKhO+vKpSnSO9tnkg0KqDoFyEheWZ+YQqsc/4U8IadXSx565bYOTvgknyCi8ixM9LwAdDKQRi6/t2GR0JyAHDxz0VRDXiQPkQsPvYVgxneKWDsLRQtwH5z3f8tYhT5KZP3ffDD3SL+B/64SL9ZRdFlLhb5BsUs=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=u21iwCncWtM37vzkQh8RiH/5RJsq1xGuU8vJ9FljP+M=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798190896224115.30966285770205;
	Fri, 25 Dec 2026 01:28:16 -0800 (PST)
Date: Fri, 25 Dec 2026 01:28:13 -0800
From: Brian Mak <brian@bmak.me>
To: stefan.ghetu@nxp.com
Cc: sofia@schn.dev, jikos@kernel.org, bentiss@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] HID: hp: Do not report a battery level before the
 headset sends one
Message-ID: <3002d444-8271-4277-a631-e30e7cb114c9@bmak.me>
References: <20261224161627.2452003-1-stefan.ghetu@nxp.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224161627.2452003-1-stefan.ghetu@nxp.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.185.41
X-ZohoMailClient: External

On Thu, Dec 24, 2026 at 06:16:27PM +0200, stefan.ghetu@nxp.com wrote:
> From: Stefan Ghetu <stefanghetu9@gmail.com>
> 
> The battery is registered as soon as the headset reports that it is
> connected, before any battery report was received. Until one arrives,
> userspace reads the initial value set in probe, 100%, and the status
> "Full". After a reconnect it reads the level and the charging state of
> the previous connection instead.
> 
> Mark the level as unknown in probe and on disconnect, and clear the
> charging state on disconnect too. Register the battery only once the
> level is known: UPower checks the capacity of a peripheral when it is
> added, and ignores the device until it is removed if it cannot be read.
> 
> The level can become unknown again shortly before the battery is
> unregistered. Return -ENODATA for the capacity and "Unknown" for the
> status in that case.
> 
> Fixes: cdda4107e527 ("HID: hp: Add support for HyperX headset devices")
> Co-developed-by: Brian Mak <brian@bmak.me>
> Signed-off-by: Brian Mak <brian@bmak.me>
> Signed-off-by: Stefan Ghetu <stefanghetu9@gmail.com>
> ---
> Changes in v2:
> - Register the battery only once its level is known, so that UPower picks
>   it up. This folds in Brian's change, posted with his Signed-off-by as
>   patch 2/4 of [1], which can be dropped from that series.
> 
> Applies on top of the pending "HID: hp:" fixes, v3 [2]. Patches 1, 3 and 4
> of [1] apply on top of this one.
> 
> Tested with an emulated Cloud III Wireless (uhid, with the report
> descriptor of a real one), not on the headset itself: the battery appears
> with the first valid level, disappears on disconnect, and does not show the
> old level or charging state after a reconnect.
> 
> v1: https://lore.kernel.org/all/20261223114215.2112485-1-stefan.ghetu@nxp.com/
> 
> [1] https://lore.kernel.org/all/20261224033418.3235929-1-brian@bmak.me/
> [2] https://lore.kernel.org/all/20261217215752.707057-1-sofia@schn.dev/
> 
>  drivers/hid/hid-hp.c | 28 ++++++++++++++++++++++------
>  1 file changed, 22 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/hid/hid-hp.c b/drivers/hid/hid-hp.c
> index 4140f0c..5a99aa9 100644
> --- a/drivers/hid/hid-hp.c
> +++ b/drivers/hid/hid-hp.c
> @@ -41,7 +41,7 @@ struct hp_headset_device {
>  
>  	/* Protects battery, battery_level, is_charging, and is_connected */
>  	spinlock_t lock;
> -	u8 battery_level;
> +	int battery_level;	/* negative until the headset reports it */
>  	bool is_charging;
>  	bool is_connected;
>  
> @@ -76,7 +76,10 @@ static int hp_headset_battery_get_property(struct power_supply *psy, enum power_
>  		val->intval = drvdata->is_connected ? 1 : 0;
>  		break;
>  	case POWER_SUPPLY_PROP_CAPACITY:
> -		val->intval = drvdata->battery_level;
> +		if (drvdata->battery_level < 0)
> +			ret = -ENODATA;
> +		else
> +			val->intval = drvdata->battery_level;
>  		break;
>  	case POWER_SUPPLY_PROP_SCOPE:
>  		val->intval = POWER_SUPPLY_SCOPE_DEVICE;
> @@ -86,6 +89,8 @@ static int hp_headset_battery_get_property(struct power_supply *psy, enum power_
>  			val->intval = POWER_SUPPLY_STATUS_UNKNOWN;
>  		else if (drvdata->is_charging)
>  			val->intval = POWER_SUPPLY_STATUS_CHARGING;
> +		else if (drvdata->battery_level < 0)
> +			val->intval = POWER_SUPPLY_STATUS_UNKNOWN;
>  		else if (drvdata->battery_level == 100)
>  			val->intval = POWER_SUPPLY_STATUS_FULL;
>  		else
> @@ -164,16 +169,17 @@ static void hp_headset_battery_work(struct work_struct *work)
>  	struct power_supply_config battery_cfg = { .drv_data = drvdata };
>  	struct power_supply *ps;
>  	unsigned long flags;
> -	bool connected;
> +	bool connected, known;
>  
>  	spin_lock_irqsave(&drvdata->lock, flags);
>  	connected = drvdata->is_connected;
> +	known = connected && drvdata->battery_level >= 0;
>  	ps = drvdata->battery;
>  	spin_unlock_irqrestore(&drvdata->lock, flags);
>  
>  	hp_headset_set_wireless_status(drvdata->hdev, connected);
>  
> -	if (connected && !ps) {
> +	if (known && !ps) {
>  		ps = power_supply_register(&drvdata->hdev->dev,
>  					   &drvdata->battery_desc,
>  					   &battery_cfg);
> @@ -189,7 +195,7 @@ static void hp_headset_battery_work(struct work_struct *work)
>  		spin_unlock_irqrestore(&drvdata->lock, flags);
>  
>  		power_supply_changed(ps);
> -	} else if (!connected && ps) {
> +	} else if (!known && ps) {
>  		spin_lock_irqsave(&drvdata->lock, flags);
>  		drvdata->battery = NULL;
>  		spin_unlock_irqrestore(&drvdata->lock, flags);
> @@ -216,6 +222,10 @@ hp_headset_parse_battery_event(struct hp_headset_device *drvdata, u8 *data)
>  	spin_lock_irqsave(&drvdata->lock, flags);
>  
>  	if (drvdata->battery_level != level) {
> +		/* The battery is only registered once its level is known */
> +		if (drvdata->battery_level < 0)
> +			schedule_work(&drvdata->battery_work);
> +
>  		drvdata->battery_level = level;
>  
>  		if (drvdata->battery)
> @@ -255,6 +265,12 @@ hp_headset_parse_connected_event(struct hp_headset_device *drvdata, u8 *data)
>  	if (drvdata->is_connected != connected) {
>  		drvdata->is_connected = connected;
>  		state_changed = true;
> +
> +		/* The next connection may start with a different state */
> +		if (!connected) {
> +			drvdata->battery_level = -1;
> +			drvdata->is_charging = false;
> +		}
>  	}
>  
>  	spin_unlock_irqrestore(&drvdata->lock, flags);
> @@ -281,7 +297,7 @@ static int hp_probe(struct hid_device *hdev, const struct hid_device_id *id)
>  	drvdata->hdev = hdev;
>  	drvdata->is_connected = false;
>  	drvdata->is_charging = false;
> -	drvdata->battery_level = 100;
> +	drvdata->battery_level = -1;
>  	spin_lock_init(&drvdata->lock);
>  
>  	drvdata->battery_desc.type = POWER_SUPPLY_TYPE_BATTERY;
> -- 
> 2.53.0
> 

For the rest of the patch:
Reviewed-by: Brian Mak <brian@bmak.me>

Thanks,
Brian
