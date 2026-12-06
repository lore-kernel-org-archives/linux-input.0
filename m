Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589391;
	b=2/EQ7w/4edE7aSOa1IvmUAggJPDAgruhuDuHM62wPpyMMvQBR7ZLNleuXf4RBy/iGTly
	 5MOdQ4Ed6GqEWN/bCpAkBY9bS2OVTAr7g1r8rZQxViYyqX7ntdmws5jdlpXowrK4QMKxP
	 FSUIT6cORGc9cMD45jvbg2FzB6QZMhYvW+e1vg5FhOLbgn/xJ11sAl4JwACav4AwYA3rY
	 22xx7mJ6T4VgUplWp+xSoFQmG/icWOvt5v9Tam17EiZQgfPe1wcxJ9WkLnGOYI28DYP6P
	 uWsSqpP5kzW//0YeQC49hNmwA6LFZCjn9yoCWGdVcZiifLM9Vy5uYowvNjOnSumVxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589391;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=/A9hJ0zePXNw0nm1ofiErnYrSEa8eFbVB9SoqRdw8VA=;
	b=f9IHMLBxBWwRFYvx8ykVas7M3Faxe0Z7nOV8GHpc1IP71inAkNFXPncKHraYKyaN2jk5
	 yUe541itqyPYagz80JCbH/jvpN+BuXFoFlxalMkW34QncKDxnNtmKy1K7Aul5IoE9lMMH
	 f5yAI3cjTj29+SqE1MH8YvIg3lWpJ4kdRJyArKJbrKk3wFXxb3eLsb/XYPdO6TXeLZBJC
	 8jhaaDrpk7s5zX6AejH8j9qH7wFK6NvzX2/596cxhcizWy5cORG+OqxfakrtAE67HGEw+
	 5THerkdFHBUmZOHV58UxRSMHT+M93yRxamp6050B90vdFUnq+0m+cl/21nupuV9cHdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA0fLmF8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CBE606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 20:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aA0fLmF8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93C931F0092B;
	Sun,  6 Dec 2026 20:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589390;
	bh=/A9hJ0zePXNw0nm1ofiErnYrSEa8eFbVB9SoqRdw8VA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aA0fLmF8mgP7/YLHF5TEHyBtXDy+unqSn9fzX35gr36uQq98BClvnj7TvBEuikZER
	 s/0/1tp5eM/Ves/HnlC02a0nRYE77mtLbVwS7sdSlBB1fddsKdLaXhCMK2K2N34D13
	 cHx1czb9OXp3jtbmD7/NkFjgD7NcRx+Xldex2CVXCH1uvsYp40vtsyzA+h/iRzVjmU
	 EQWed/LyHE6tBe9SXKq44UhqkNZxXRyoHdkHOEIYxg8mUoodEaYDRdwG7fH1v+trju
	 N9Eo94hArRhp4WPFrfPUZoGPGZl4J3tcbkiE1dPd9+bM2XrT62Wk4gZdWuK/x6RN4A
	 Us7Yq4HeW9N2w==
Message-ID: <sashiko-outbox-252840@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] HID: amd_sfh: Re-trigger stalled first MP2 v2
 enable command on cold boot
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Iliopoulos" <jxftw2424@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261206-hp-envy-15-eu0xxx-v1-3-1a989fda86e5@gmail.com>
References: <20261206-hp-envy-15-eu0xxx-v1-0-1a989fda86e5@gmail.com>
 <20261206-hp-envy-15-eu0xxx-v1-3-1a989fda86e5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 20:36:30 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] HID: amd_sfh: retried flag reuse breaks companion recovery
- [Low] HID: amd_sfh: companion retry fails to deduct elapsed time from
  timeout_us
--

commit 2318bea3727f54b419886e52002eeddc7fc0fc18
Author: John Iliopoulos <jxftw2424@gmail.com>

HID: amd_sfh: Re-trigger stalled first MP2 v2 enable command on cold boot

When waiting for SENSOR_ENABLED with a zero initial AMD_P2C_MSG(0), this
commit splits the 10-second poll in amd_sfh_wait_response_v2() into an
initial 2-second wait followed by a single AMD_C2P_MSG0 re-write and an
8-second poll.

> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh=
-hid/amd_sfh_pcie.c
> index a2ddd1b5b1e5c..8eb001963d46c 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c

[ ... ]

> @@ -68,15 +69,20 @@ static int amd_sfh_wait_response_v2(struct amd_mp2_de=
v *mp2, u8 sid, u32 sensor_
>  {
>  	union cmd_response cmd_resp;
>  	u32 prev_p2c0 =3D mp2->prev_p2c0;
> +	u32 timeout_us =3D AMD_SFH_RESP_TIMEOUT_US;
> +	bool cold_boot =3D sensor_sts =3D=3D SENSOR_ENABLED && !prev_p2c0;
>  	bool retried =3D false;
> =20
>  	for (;;) {
> +		u32 poll_us =3D (!retried && cold_boot) ?
> +			      AMD_SFH_COLD_RETRY_US : timeout_us;
> +
>  		if (!readl_poll_timeout(mp2->mmio + AMD_P2C_MSG(0), cmd_resp.resp,
>  					amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts) ||
>  					(!retried &&
>  					 amd_sfh_resp_v2_is_companion(cmd_resp, prev_p2c0,
>  								      sid, sensor_sts)),
> -					AMD_SFH_POLL_INTERVAL_US, AMD_SFH_RESP_TIMEOUT_US)) {
> +					AMD_SFH_POLL_INTERVAL_US, poll_us)) {

[ ... ]

> @@ -100,6 +106,25 @@ static int amd_sfh_wait_response_v2(struct amd_mp2_d=
ev *mp2, u8 sid, u32 sensor_
>  			continue;
>  		}

[Severity: Low]
Can the companion-retry path exceed the 10-second overall timeout?

Unlike the cold-boot branch below, this continue does not deduct elapsed
time from timeout_us, so the retry polls for another full 10 seconds (up
to 12.05 s on cold boot, or 20.05 s otherwise).  Tracking a ktime_t
deadline across iterations would enforce the 10-second limit on both paths.

> +		/*
> +		 * On cold boot, some MP2 v2 firmwares latch the first ENABLE_SENSOR
> +		 * command without writing P2C_MSG0 until a second C2P doorbell arrive=
s.
> +		 * Re-trigger once if P2C_MSG0 is still zero after the initial wait,
> +		 * then poll for the remainder of the overall timeout.
> +		 */
> +		if (!retried && cold_boot) {
> +			if (cmd_resp.resp =3D=3D 0) {
> +				dev_dbg(&mp2->pdev->dev,
> +					"sid 0x%x cold-boot command stalled, retrying\n",
> +					sid);
> +				writel(readl(mp2->mmio + AMD_C2P_MSG0),
> +				       mp2->mmio + AMD_C2P_MSG0);
> +			}
> +			retried =3D true;
> +			timeout_us -=3D poll_us;
> +			continue;
> +		}

[Severity: Medium]
Does setting retried =3D true here disable companion-sensor recovery for the
remaining 8-second poll?

When a companion-emitting sensor such as gyro_idx is enabled with a zero
prev_p2c0 and the 2-second poll expires, retried is set to true even if
cmd_resp.resp was non-zero and no retry was issued.  A companion response
overwriting AMD_P2C_MSG(0) during the 8-second wait is then ignored.

amd_sfh_wait_response_v2() then spins for the full 8 seconds and returns
SENSOR_DISABLED, causing amd_sfh_hid_client_init() to skip registering the
sensor.  Clearing cold_boot =3D false here (and on the companion-retry path)
instead of setting retried =3D true would keep the two states separate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-hp-envy-15=
-eu0xxx-v1-0-1a989fda86e5@gmail.com?part=3D3
