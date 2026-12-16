Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439207;
	b=O9qzPU1y4lYfDY6p80qhIWx49rm1BuLnwiQsDfGuPfkvzNMUlhxtTtSdlVvbgF5ef72Z
	 FZRswhQZDHfaj4f4uFPZy1f9Tb/tH1LOzrYLasVF/qyEt9lNxCMj538Y62mNx7EIDGpuU
	 gpU/XJuv5CryRj9Bv3yas/x1DL/Bha9Uq96NdIToKoARam67pflNGR7F448wb4k+WAlVt
	 SOgSgzZ6d94u1z6WUZiO72oKAE5D0MOP9uRNxTbMsDm1eHVmzVEYO16fk6sdLTt2GBYU9
	 oxuPHzdWRSqYAOJXyurvS3uAUwQZtVMCeOI4uOcaWU81NX43L+Bog+bE3TNHuhJLRCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439207;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=byQQXMxqMvBMCArQK+WnIclpXDQLRMDbbQ7P8BdRaP8=;
	b=tlG1oPpZTH9s8l7zMtvwgXnL2dNBnJjxZy71eMm+zmitifQ9BnOSWHP18wR/4bpCkOie
	 zZjl9rZga2UrGVMWtP2ZNlunFiJG0YKjr5+gqgtNOxTMtnN6tW/QgcEA9/Zcwt0IpggC5
	 py9xNvl4Yjmue9IT7kltIizRhWx+804aWWSoTHhqM0deapGwWsY2L0jZlsXh4wacgjsV2
	 6qXt+HBVqwou2Cs1eE40SAumcEavbFFQvplRIbwzkdAFCqqAj2fFtfBHQwRpKEybzL383
	 KBKcvL9hFWPZJvnW4r78POEl6UYXT9NjpzogOkwg1aHW9oB0v9oiqmaRPZTaoNrICwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PGXHLYU4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB41606A31D;
	Wed, 16 Dec 2026 16:40:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PGXHLYU4
ARC-Seal: i=1; a=rsa-sha256; t=1797439180; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=jsfI9BTFu5DPw+B6BBCDnFtSUyR7yVIIzxXZj1y/XmjUHpxLeTnVjcTl00nl87fsASI8YWzw90G0tfotati2Wlqp9BjjworXcJwNRk5NihlHxW0iGpPGW7gd/bM7ulfyc2LVpOHTcNjhUfgJ9pSNsnkwsaMLoqaGuBnKDCXC6co=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797439180; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=byQQXMxqMvBMCArQK+WnIclpXDQLRMDbbQ7P8BdRaP8=; 
	b=XiQYZLWOjGbLIFpTpZJSpvIepEg9XMR5uap86AhkPTFclmZQ8rzMU048f9dClsbg5feNqVh+HXRhv/A1PdmM0fgiLr6byHCPiyvJOCQg8APNIjJeSexcWXGfvX9KC2QFq33mpYsjMuHMLOq/I+xx+PQZnhbCW12sWwKVJ4ahDkI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=PGXHLYU47R4XJZNGV7zU+WrV2MmxswgVDEa1N7+uG37Cei2YLh+vC6EdcGc/DhnGIcHKfDpGObZLvMOFUTNZu9Plx84EtNvvTtKJ5ZuoXWlMbyrb4opqirPcjT7y1logM6Ioz6WGIikdpPJGkJ5WP5aVOtOGXL1iPp2UCU88Ff/669yLjQlPeoTvA8uJVOb4fgm+OwhpaptY3wEHKIf9mKfguS64HNgXRAcysYhEyzA0FGBm2A1Y+GcnkKn7NAoLa7cGSbX5o8NDabDudou3Eeuhkg8Pcb7F1k13pyHlad/yOzFmONCthq5C+iqJAR0HrWjK+HZDDDgQSJiarOSnPg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=byQQXMxqMvBMCArQK+WnIclpXDQLRMDbbQ7P8BdRaP8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797439176779808.1755888796471;
	Wed, 16 Dec 2026 08:39:36 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/5] leds: trigger: Do not attach a trigger to an
 LED being unregistered
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Griffin Kroah-Hartman <griffin@kroah.com>, Hans de Goede <hansg@kernel.org>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Corentin Chary <corentin.chary@gmail.com>, 
 "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 David Lee <david.lee@trailofbits.com>, Rong Zhang <i@rong.moe>, 
 James Ye <jye836@gmail.com>, Armin Wolf <W_Armin@gmx.de>, 
 Dominik 'Disconnect3d' Czarnota <dominik.czarnota@trailofbits.com>, 
 linux-input@vger.kernel.org, platform-driver-x86@vger.kernel.org, 
 linux-leds@vger.kernel.org, sashiko-reviews@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261215-leds-unregister-v3-2-aambrozewicz@nvidia.com>
References: <20261215-leds-unregister-v3-0-aambrozewicz@nvidia.com>
 <20261215-leds-unregister-v3-2-aambrozewicz@nvidia.com>
Date: Thu, 17 Dec 2026 00:39:24 +0800
Message-Id: <179743916473.769291.4173192690376603419.b4-review@b4>
X-Mailer: b4 0.17-dev-a1972
X-ZohoMailClient: External

Hi Adrian,

Thanks for working on this.

On Tue, 15 Dec 2026 10:56:36 +0100, Adrian Ambrozewicz <aambrozewicz@nvidia.com> wrote:
> Registering a trigger can attach it to an LED on leds_list with a
> matching default. led_classdev_unregister() removes the LED's trigger
> before taking it off leds_list, so a trigger registered in between stays
> attached to the freed LED.
> 
> Refuse a non-NULL trigger in __led_trigger_set() with -ENODEV once
> LED_UNREGISTERING is set. Callers hold trigger_lock, under which
> led_classdev_unregister() sets the flag before removing the trigger, so
> an earlier attach is removed there and a later one refused. Skip an LED
> being unregistered in led_match_default_trigger() too, so
> led_trigger_register() does not write its flags while
> led_classdev_unregister() reads them unlocked.
> 
> [...]

Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

