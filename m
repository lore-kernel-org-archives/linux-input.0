Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796589914;
	b=i+mqy0vaTuXODphHYEePmWVFyOHHldm4kFT/wQ7p8eD9yYGRIaIMpatQY5ptBeVTJiPW
	 u2YqEleGubq6gJ1Ohk+p6bVN//QodQvwkMdpN3PU4V8JRx0hLIlVoOedmZYhnomZgQ0RA
	 sMB5u4mLxPFapS+ZyE4MFE6c/zFxzBZWrBGDqi4XHmbqBCKLTbiurTQ+kG7yaWLw9FIxn
	 dntaTJ++jkzkQH+DBPu++LknWylicmYDptlMHw3as/gRYbjeUxvAt7vgvV+XG34cICBbl
	 cYJ6h0vQFYv80TPXBT+e7QwR0WVqdJMER3yheBeg1Q6r8AYb3h4Qbp8HzN4ObKeYQ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796589914;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=LpjtCRabu+qqxzVTyTvzlxBdKsSycgyqjdyP+w0o7VY=;
	b=zczYIyQy4Aw6s51k932LfInPiL+AcHCDz6HFaI5gpdB43oaNuTypSKQ4L7xksXFLx5Ia
	 MW4HZjQeyIosKuKPslZvdOBrWOuA4a0HTzU+dX2Cm5rOHnk6RiwEI5Z7veclPE2x7ahXO
	 UNZpkOqLupAmfhkO2lITMoJ1QKpF6B5J7Dg9aniKcDoKem1dO99JLvdnUSP2vG69q6fkT
	 xDJOY6Un4CkY4fjI3SiJTR2PTwT0Z9pTZmoFdWL1yDnLWMbysr+0mrpJj1NzeTWZlvZ/r
	 hUw5MRmpN7szT4nC6Q8cfMeo69/d8v1ArD0YhBRsZAu/VvZ2DB1hBzkeNaSE5mAPNfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZZpXLY/K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C26B606A31F
	for <linux-input@vger.kernel.org>; Sun,  6 Dec 2026 20:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZpXLY/K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC0A1F0093B;
	Sun,  6 Dec 2026 20:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796589914;
	bh=LpjtCRabu+qqxzVTyTvzlxBdKsSycgyqjdyP+w0o7VY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZZpXLY/KpYt6Xtw5CyRogQO4TYaQygp8SlGxvYQggGAgsxjHyquiPRElEAE9xMq+/
	 U+kzXqlKjUj5aFwVQqJcWVJ5rFYNZftmtkdd9aaYiOcsJE7PfUcQGgiQXaaPtV+Kvy
	 sTy2Pldwm00ut678ngsmbytNnh+j8veOC6sfMvfX6XAIgODIeg03ao+/bf8mN1Z4Do
	 S2F0xC8pRKy6EZasSrBtCgv0u59hwP6M3ZQxL1sCicDBzATD0qA2A7+K1jg/TTzZTq
	 n6NWAPdWTXjWceZUCxpbgJURJiXziGE8ad8lCAUIF9vcp6c8tOyTLTh1bpw8vephq+
	 6KEUpX9eSaNwA==
Message-ID: <sashiko-outbox-252848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] HID: amd_sfh: Handle MP2 v2 companion sensor
 response overwrites
Reply-To: sashiko-reviews@lists.linux.dev
To: "John Iliopoulos" <jxftw2424@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261206-hp-envy-15-eu0xxx-v1-2-1a989fda86e5@gmail.com>
References: <20261206-hp-envy-15-eu0xxx-v1-0-1a989fda86e5@gmail.com>
 <20261206-hp-envy-15-eu0xxx-v1-2-1a989fda86e5@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 20:45:13 +0000
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] HID: amd_sfh: spurious companion retry in
  amd_sfh_wait_response_v2()
- [Medium] HID: amd_sfh: amd_sfh_wait_response_v2() doubles timeout to
  20s on retry
- [Low] HID: amd_sfh: 50 us poll in amd_sfh_wait_response_v2() lacks
  backoff
- [Low] HID: amd_sfh: amd_sfh_resp_v2_is_companion() misses repeat
  companion value
--

commit 910e919bce59563c93deff5ae73fe722eae04ced
Author: John Iliopoulos <jxftw2424@gmail.com>

HID: amd_sfh: Handle MP2 v2 companion sensor response overwrites

This patch captures AMD_P2C_MSG(0) before issuing MP2 v2 start and stop
commands, reduces the response poll interval to 50 us, and retries
AMD_C2P_MSG0 once if a companion sensor response appears to overwrite the
requested sensor's completion.

> diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh=
-hid/amd_sfh_pcie.c
> index f70669bb403ed..a2ddd1b5b1e5c 100644
> --- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> +++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
> @@ -44,16 +44,64 @@ static bool intr_disable =3D true;
>  module_param_named(intr_disable, intr_disable, bool, 0444);
>  MODULE_PARM_DESC(intr_disable, "override the interrupt disable sensor bi=
t");
> =20
> +#define AMD_SFH_POLL_INTERVAL_US	50
> +#define AMD_SFH_COMPANION_WAIT_US	50000
> +#define AMD_SFH_RESP_TIMEOUT_US		10000000

[Severity: Low]
Does polling uniformly at 50 us across the full 10-second timeout generate
excessive hrtimer wakeups and MMIO traffic?

readl_poll_timeout() sleeps with usleep_range((sleep_us >> 2) + 1, sleep_us=
),
which for 50 us produces 20,000 to ~77,000 wakeups and BAR2 reads per secon=
d,
preventing deep CPU C-states when a sensor takes seconds to respond or times
out.  Fast 50 us polling could be limited to a short initial window before
backing off to 500 us or coarser.

[ ... ]

> +static bool amd_sfh_resp_v2_is_companion(union cmd_response resp, u32 pr=
ev,
> +					 u8 sid, u32 sensor_sts)
> +{
> +	return resp.resp !=3D prev &&
> +	       resp.response_v2.response =3D=3D sensor_sts &&
> +	       resp.response_v2.status =3D=3D 0 &&
> +	       sid !=3D 0xff && resp.response_v2.sensor_id !=3D sid;
> +}

[Severity: Low]
Can requiring resp.resp !=3D prev miss a fresh companion overwrite when
AMD_P2C_MSG(0) already holds the identical companion response from an earli=
er
attempt?

For example, in an op_idx-only (or op_idx plus HPD_IDX) configuration, if
amd_sfh_resume() times out after a companion overwrite, sensor_sts stays
SENSOR_DISABLED and the next amd_sfh_suspend() skips stop().  The following
amd_sfh_resume() then captures that stale companion value in prev_p2c0,
bypassing companion detection and spinning for the full 10-second timeout.

> +
>  static int amd_sfh_wait_response_v2(struct amd_mp2_dev *mp2, u8 sid, u32=
 sensor_sts)
>  {
>  	union cmd_response cmd_resp;
> +	u32 prev_p2c0 =3D mp2->prev_p2c0;
> +	bool retried =3D false;
> +
> +	for (;;) {
> +		if (!readl_poll_timeout(mp2->mmio + AMD_P2C_MSG(0), cmd_resp.resp,
> +					amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts) ||
> +					(!retried &&
> +					 amd_sfh_resp_v2_is_companion(cmd_resp, prev_p2c0,
> +								      sid, sensor_sts)),
> +					AMD_SFH_POLL_INTERVAL_US, AMD_SFH_RESP_TIMEOUT_US)) {

[Severity: Medium]
Does the retry iteration double the worst-case wait from 10 seconds to up to
20.05 seconds?

Passing the full AMD_SFH_RESP_TIMEOUT_US on every iteration means a late
companion response followed by a failing or re-overwritten retry stalls for=
 a
second full 10-second timeout during probe, suspend, resume, or removal.
Tracking a single deadline across iterations and passing the remaining time
would keep the 10-second bound.

> +			if (amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts))
> +				return cmd_resp.response_v2.response;
> +
> +			/*
> +			 * MP2 firmware may emit a response for an internal companion
> +			 * sensor just before or after the requested sensor, overwriting
> +			 * P2C_MSG0. Wait briefly in case the requested response is still
> +			 * arriving, otherwise re-trigger the command once.
> +			 */
> +			if (!readl_poll_timeout(mp2->mmio + AMD_P2C_MSG(0), cmd_resp.resp,
> +						amd_sfh_resp_v2_matches(cmd_resp, sid, sensor_sts),
> +						AMD_SFH_POLL_INTERVAL_US,
> +						AMD_SFH_COMPANION_WAIT_US))
> +				return cmd_resp.response_v2.response;
> +
> +			dev_dbg(&mp2->pdev->dev,
> +				"sid 0x%x response overwritten by 0x%08x, retrying\n",
> +				sid, cmd_resp.resp);
> +			writel(readl(mp2->mmio + AMD_C2P_MSG0), mp2->mmio + AMD_C2P_MSG0);
> +			retried =3D true;
> +			continue;

[Severity: Medium]
Can a trailing companion response from the preceding sensor trigger a
mid-flight retry of AMD_C2P_MSG0 and consume the single retry allowance for
the next sensor?

Callers such as amd_sfh_resume() issue consecutive start() commands back to
back with no delay (for instance, gyro_idx followed by op_idx):

Host                              MP2 firmware
start(gyro_idx)
wait_response(gyro_idx)
                                  P2C_MSG0 =3D gyro_idx enabled
returns SENSOR_ENABLED
start(op_idx)
  prev_p2c0 =3D gyro_idx enabled
  C2P_MSG0 =3D enable op_idx
                                  P2C_MSG0 =3D 0x15 enabled (gyro companion)
wait_response(op_idx)
  is_companion() =3D=3D true          <-- misattributed to op_idx
  waits 50 ms (op_idx still busy)
  re-writes C2P_MSG0, retried=3D1   <-- mid-flight retry, consumes retry sl=
ot

If op_idx takes more than 50 ms to initialize, its single retry is spent on
gyro_idx's trailing companion.  When op_idx's own companion later overwrites
P2C_MSG0, recovery is disabled and op_idx times out after 10 seconds as
SENSOR_DISABLED.

Also, if MP2 writes a non-zero error status for the requested sensor during
the 50 ms wait, amd_sfh_resp_v2_matches() ignores status !=3D 0 and trigger=
s an
unnecessary retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206-hp-envy-15=
-eu0xxx-v1-0-1a989fda86e5@gmail.com?part=3D2
