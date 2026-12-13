Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197899;
	b=ZBo9EDUwfhDa5LUu4bIX0GV6mk59CCswSVzce4PIFCJQis1VyDOz16fmak8ErPlGSnqb
	 xqgAOmLlqtncEIBbHh854H+DAqkbb5993IW3fwutM/OGQCfixTHJ8/xJgHKIQJ7sVQdeF
	 z3S5W+tIdyAo4ij2H9OzWaJBk50mCkcoHHRZ8eh/bCKhtI+xZvyva7SqyL9aBYIuP5qf3
	 lOkDbLOdqBtdQJAt6Qqm1oNCUxtOh/CVgay+Pa9MxxZz9wH9cjusD60cMJHcsB9U4m40l
	 bc0EEa6NncMywBem5VKrhXHG1CThJfv+s4d64o+hXiJMKrEkIdYbHLO47u0dJPHnWKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v1qhgbFyQnSNLbniVHd8CIhqea+DQl+2k/y8JWCHhfE=;
	b=4/ebXQRoqLdjVZ0Q080vdrHkqo15q/R/s/ANpkANm5Cl6Lm67jf3Z//8/VrpqNxp+7YF
	 +muCishKW4ocubN2cNFdYtzcsxTrz2izwFTPbht4rNNiJG3p2cpCrs4cAjKENUMbypzXh
	 I4iXn7kTuqgjsU+UHuez/WsHGUYzhRiY4XLlbHTVCczJs+OuQxtOrdNbMxN0AW/9sUOAS
	 0EDoXCMZmHvDYVCPxGJw+aBEqfUAXhx+dKe0wDVJ2HwHVipA9vHgziVFD59kT7qgbqutW
	 CieK26ulp9LMfmshwAPVO7e9XbWt3Le59VjAhqrSPm6tTFomkUZajMeVqiTloDuOh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZtyHKtc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C22606A31D
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 21:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZtyHKtc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06E6D1F01562;
	Sun, 13 Dec 2026 21:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797197899;
	bh=v1qhgbFyQnSNLbniVHd8CIhqea+DQl+2k/y8JWCHhfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HZtyHKtcYX8ucpHkMPqjCfOAYrVGfDYDfDHuwIH7ngWYPVq/7qwk05cxxvtZ3WYsx
	 xjwuFAGjsESlLhmqmIWyRzGy4MXD46L45SsZFa1B+aaaVcxeldGdVy2nl9XtyLCkiP
	 zq4ABoQABQFNdfhz1Q/c8l4Av/uB74/4nN7FpkUg+bIidN5jIPdi1So07PECGLfTyo
	 QUvp3J30oZyW9utVwISmqQ5lV7hnkXQJ6guxZSDh3VIW4ceX5msPRcryQ5ayatyN8m
	 u7jhI0qWVkbpygU2fFQuIFgdaPWVzaSKpoSS6wLttMZ5ultgKoF+dr8bm1X+PGB+Va
	 rJakDfN4JNsBA==
Message-ID: <sashiko-outbox-267294@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 01/20] HID: asus: fix stale
 CONFIG_ACPI_PLATFORM_PROFILE reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261213212922.68817-2-denis.benato@linux.dev>
References: <20261213212922.68817-1-denis.benato@linux.dev>
 <20261213212922.68817-2-denis.benato@linux.dev>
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
Date: Sun, 13 Dec 2026 21:38:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hid: asus: commit message hides cross-tree
  CONFIG_PLATFORM_PROFILE dependency
--

commit 74170644ff7645cf1ffdb7950c77a6a152a21390
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: fix stale CONFIG_ACPI_PLATFORM_PROFILE reference

This commit updates the two IS_REACHABLE() guards in
asus_platform_profile_cycle() and asus_work() from
CONFIG_ACPI_PLATFORM_PROFILE to CONFIG_PLATFORM_PROFILE.

> Commit 699041135f75b ("platform profile: Extract the core from ACPI")
> replaced CONFIG_ACPI_PLATFORM_PROFILE with the firmware-independent
> CONFIG_PLATFORM_PROFILE but missed hid-asus.c.

[ ... ]

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index ec08b3908465f..e41874df54003 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c
> @@ -438,7 +438,7 @@ static int asus_platform_profile_cycle(struct asus_dr=
vdata *drvdata)
>  	struct asus_worker *worker =3D drvdata->worker;
>  	struct asus_work_action *action, *pending;
> =20
> -	if (!IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE))
> +	if (!IS_REACHABLE(CONFIG_PLATFORM_PROFILE))
>  		return 0;
> =20
>  	guard(spinlock_irqsave)(&worker->lock);
> @@ -870,7 +870,7 @@ static void asus_work(struct work_struct *work)
>  		asus_kbd_wmi_fan(worker->hdev, &action->data.fan_hid_data);
>  		break;
>  	case PLATFORM_PROFILE_CYCLE:
> -		if (!IS_REACHABLE(CONFIG_ACPI_PLATFORM_PROFILE))
> +		if (!IS_REACHABLE(CONFIG_PLATFORM_PROFILE))
>  			break;
>  		ret =3D platform_profile_cycle();
>  		if (ret)

[Severity: Medium]
Can IS_REACHABLE(CONFIG_PLATFORM_PROFILE) silently disable Zenbook Duo Fn+F
platform-profile cycling if this patch is applied to hid/for-next before
commit 699041135f75 ("platform profile: Extract the core from ACPI") is in
its ancestry?

Commit 699041135f75 ("platform profile: Extract the core from ACPI") did not
miss hid-asus.c; that file had no platform_profile references on that branc=
h.
Instead, commit d220bf485598 ("HID: asus: Cycle the platform profile from t=
he
Zenbook Duo profile key") added the guard independently on the HID branch.

Neither commit is an ancestor of the other.  On hid/for-next alone,
CONFIG_PLATFORM_PROFILE is undefined, so both IS_REACHABLE() guards compile
without warning and silently evaluate to false.

The commit message should describe this as a cross-tree conflict between the
two commits, and the change should either be coordinated once both trees me=
rge
or check both CONFIG_PLATFORM_PROFILE and CONFIG_ACPI_PLATFORM_PROFILE duri=
ng
the transition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213212922.6881=
7-1-denis.benato@linux.dev?part=3D1
