Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796660993;
	b=mg/D9PWkjMiy649RC9OjZ1iEHAAYw4acxVn6FRAeoLIdTWsg4U8u3qY6jwXpJTCB/6e1
	 k/zdAZbRW6zWkhxiprd1j+3qw72rM16nBHODYeyz7S8q+bSGoHvT+miGMLQhMoavBweh6
	 ic37/+P4Eor9XYVr+xaex2c4ifGyEJEBTPn4CSCFXWJ1OmGYT3F+itwHx9doFS/uXny9d
	 zaGDDtgDGkL3SOiPIKgKs6HUeUCZ/dWzVfIYfv68K0OC0bPxlW9Kd1o2/63FAeIkl/vyH
	 JgAzpKRvpMml55xnaZgSsD4PjaV3Z2sNpzw+eTmhZ5i/DTfImhvGfB13RaqQ3MtLHpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660993;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=leABeFMGC0/5nh4sSztRERlsc8JLxPulrY3QPnUXq0s=;
	b=ZvAvynZu9rI1PEQe3P7RBICru6g8eMy/BMTkq3HJ65MLzD6WS2bAE9K+kfQxbhzxVOZP
	 Fq1SwV0jezaZxZbnU0uYLKgPp7UHSuGnNIfPFVT1RI+gqAPm+7llJ+Pqdpbid1q8J78qe
	 3zmSrdt/dCctQCp4ftbmO/ZVur4JGyPbVWOh6lQYXeSyK6Y7KJlA3y51MbWhz1RqnHinW
	 rqLTUBnsgKAbiiHrp2Yk/AQcSUfvaiq82NX8Tb0N++Bs/7gRrxJYAVaSI0CRrt3So2+L5
	 QjTZII0bEEWfpvgox5QKz/qvrYzBNw2lSm0DfX/zlwvU1ACDUeV7z/u3K+S/3EDHsEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qvXNwRAn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.122
Received: from sender5-pp-g122.zoho.com (sender5-pp-g122.zoho.com [165.173.182.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5632C606A31D;
	Mon,  7 Dec 2026 16:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5632C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=qvXNwRAn
ARC-Seal: i=1; a=rsa-sha256; t=1796660963; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PXuO1DcqHEq7EZE/eUszYfzzdABnA2n5hII6njDKwJQwYwMrCJjR4AdfiQ5KCoGkWv8mfC+lGrC0chxXtTOxWOKhc8gLEEfOmC7gUoGZloOgbG1x1JFQUOESBKPmTA3zdXAt/G++XONyflf5LocIlyjuAepeB4cYZaI/I5FdEZw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796660963; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=leABeFMGC0/5nh4sSztRERlsc8JLxPulrY3QPnUXq0s=; 
	b=AicSfOeDvBYJON/OkqkExP3hEww9p5t7/iDI3XXtjoCo4xMFAnqziXQ4itNsWjb79DPG+ZbgeQ0Ej9n0pR1tXuT3uwFpQQQ75gC2fUIyvGGpEED0PqDyJGcpaScPpspjV5w2bGWZLT5MLVxlcL+SHlIjqqMDrnA7MA3UCUOPt0s=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=qvXNwRAnuNPchsbS/abb++bsR5eVutTDJ3ZWFfBgcG+MG76Os2uxiAXD0wUwE+uSrUu9zQoDfJDglfWPdllLkFZCorJoRmbgyk2d0GR7rj8bti3Cwx9slb76DVqVI7ZO1jQ+Z+o6zZ3SxwnDlbItO9b7L1sX5PYVVoipsV9F9GszwNS4GYKS8vTz/qj/IjLI88voWPlc5JqMAIbb5MF0RtcFvXFVbvelEieJNymYlwWu0BKlXNnhOBY9/xBZXizEaWjSz4nfrp6i7dCImgPP7r3/3NsfL3N7i++QYgXcXP9bc7oy03OWzbRlOKSwg+Vj7sCtTZp+XxN/lPhYM94LxQ==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=leABeFMGC0/5nh4sSztRERlsc8JLxPulrY3QPnUXq0s=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796660961728609.4871459164775;
	Mon, 7 Dec 2026 08:29:21 -0800 (PST)
Message-ID: <c6febb5ce7d0f6d805ede1d793e4a6e6abe2e629.camel@rong.moe>
Subject: Re: [PATCH 3/3] leds: trigger: Do not attach a trigger to an LED
 being unregistered
From: Rong Zhang <i@rong.moe>
To: Adrian Ambrozewicz <aambrozewicz@nvidia.com>, Lee Jones
 <lee@kernel.org>,  Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, Hans de Goede
 <hansg@kernel.org>,  Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires
 <bentiss@kernel.org>, Corentin Chary	 <corentin.chary@gmail.com>, "Luke D.
 Jones" <luke@ljones.dev>, Denis Benato	 <denis.benato@linux.dev>, Ilpo
 =?ISO-8859-1?Q?J=E4rvinen?=	 <ilpo.jarvinen@linux.intel.com>, David Lee
 <david.lee@trailofbits.com>,  James Ye <jye836@gmail.com>, Armin Wolf
 <W_Armin@gmx.de>, Dominik 'Disconnect3d' Czarnota	
 <dominik.czarnota@trailofbits.com>, linux-input@vger.kernel.org, 
	platform-driver-x86@vger.kernel.org, linux-leds@vger.kernel.org, 
	sashiko-reviews@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
In-Reply-To: <20261207-leds-unregister-v1-3-aambrozewicz@nvidia.com>
References: <20260709101210.104975-1-david.lee@trailofbits.com>
	 <20260709103011.60FE51F000E9@smtp.kernel.org>
	 <20260723112813.GA3363113@google.com>
	 <20261207-leds-unregister-v1-0-aambrozewicz@nvidia.com>
	 <20261207-leds-unregister-v1-3-aambrozewicz@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 08 Dec 2026 00:28:21 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Adrian,

On Mon, 2026-12-07 at 15:04 +0100, Adrian Ambrozewicz wrote:
> Registering a trigger can attach it to an LED on leds_list with a
> matching default. led_classdev_unregister() removes the LED's trigger
> before taking it off leds_list, so a trigger registered in between is
> attached to an LED about to be freed and never detached.
>=20
> Refuse a non-NULL trigger in __led_trigger_set() with -ENODEV once
> LED_UNREGISTERING is set. Callers hold trigger_lock, under which
> led_classdev_unregister() sets the flag before removing the trigger, so
> an earlier attach is removed there and a later one refused. Also clear
> LED_INIT_DEFAULT_TRIGGER, which led_match_default_trigger() set, so a
> re-registered LED does not pass it to a later activate().
>=20
> This patch depends on patch 1 of this series. Before v7.4, apply only
> after a backport of "leds: class: Refuse sysfs writes once unregistration
> has started" setting LED_UNREGISTERING under led_access and trigger_lock
> before removing the trigger, and clearing it on registration.
>=20
> Rong Zhang's series had this check [1], dropped before merging.
>=20
> In QEMU on a v7.4-rc1 based tree, unbinding a test driver while loading
> and unloading its LEDs' default trigger module gave 1533 KASAN reports in
> 300 cycles; none with this series.
>=20
> Fixes: c3bc9956ec52 ("[PATCH] LED: add LED trigger tupport")
> Cc: stable@vger.kernel.org # see patch description, needs "leds: class: R=
efuse sysfs writes once unregistration has started"
> Suggested-by: Rong Zhang <i@rong.moe>
> Link: https://lore.kernel.org/linux-leds/20260821-leds-trigger-hw-changed=
-v5-8-3e00d6c4a936@rong.moe/ [1]
> Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
> ---
>  drivers/leds/led-triggers.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>=20
> diff --git a/drivers/leds/led-triggers.c b/drivers/leds/led-triggers.c
> index f16603b5ff4..8cd85f7ebca 100644
> --- a/drivers/leds/led-triggers.c
> +++ b/drivers/leds/led-triggers.c
> @@ -245,6 +245,13 @@ static int __led_trigger_set(struct led_classdev *le=
d_cdev, struct led_trigger *
>  =09const char *name;
>  =09int ret;
> =20
> +=09/* A trigger attached while unregistering could outlive the LED. */
> +=09if (trig && (led_cdev->flags & LED_UNREGISTERING)) {
> +=09=09/* No activate() will consume it. */
> +=09=09led_cdev->flags &=3D ~LED_INIT_DEFAULT_TRIGGER;
> +=09=09return -ENODEV;
> +=09}

I dropped this because it was:

- needless in later revisions
- fragile because of existing RMW operations

Now that PATCH 1 has protected led_cdev->flags, this should be fine as
long as `led_cdev->flags &=3D ~LED_INIT_DEFAULT_TRIGGER' is dropped.

I'd also suggest that, if you are interested in doing so, you can convert
all RMW operations into test_and_{set,clear}_bit() or similar atomic
operations (in a later revision or a follow-up series), so that we can
get rid of the RMW nightmare.

Thanks,
Rong

> +
>  =09if (!led_cdev->trigger && !trig)
>  =09=09return 0;
> =20
