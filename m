Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304030;
	b=iOa3yYPaoATqHqfB7Q0XcAOPkey4C7o8YFJMfWicNescpqp+ApLDaH6Oj7gxXJ2Xbgxb
	 c1iwMldkYos3nFqNouCX2ewKmXboENBvo2i7L6qK2p5wIpFaDl4GT/+hv55coBiuEzZSr
	 n4RTVN4lB/fYYxPhv12O+PPVbxx1A8tclBc4FZ/WdWbczklYD8DvjgjDslhukh7zyzLnn
	 tFmYOL61a9nwNZxel+QgJlaSLO4NI8ethk3Qq2C/Vwir+Bwr+pRPQ73b7a9kSDI9ro1f0
	 /YTs5kAvfQicuqiygiFwm0FjqVYFQ8y1rm12RgZvqJrlzXQFwr7UEuxqX+lL+gICn5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oE802fPtK1KlhmrH6HrB/JJV6WACj2gs4UxYlyDMPy8=;
	b=Qr3lZiHLAVqzRqxtufJlLCboXRTegfdiJ0HILq8Z3r2pbOoPuimjFIfkuwAOyk0Xx19v
	 En5EQ0ix+tGdd/ICHBYKWtmp8/mIzCl9t6Be2PvDyXKWmW7bLk4p0zH8kIY50rvPrnq/+
	 SGLJNExE9QDw1a/IlrH8TAXVobyKZRcPF0xrC2vn+Od/eQ6IF5pPRAoT/MVhTBB4Gvrbv
	 dfFhMhB2J1lUAw8bnkf4vvniKaFC5OHusbfwRAqCL0pqHFZ3lVhDZKPBWFfWOsRgChGXH
	 guwnw04jk7HaDNCNT9ubWqBiat0ocjTHjoKMoP/3LW6dkffzRS/XGPEpeshsdcjn4qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGCCQlYF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A959606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 03:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KGCCQlYF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EAFE1F00936;
	Tue, 15 Dec 2026 03:07:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304029;
	bh=oE802fPtK1KlhmrH6HrB/JJV6WACj2gs4UxYlyDMPy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KGCCQlYFyCJgrGFLSvJAUe/NGfaafDbbhnXrkZdj0dS2ABO/0mWMw51AG5Dl/M/6q
	 S0mbEzvHraqozF77gAT/GIRVXiD1uralI41ja4MGf7JtStCAAMJ3HYnSJSpQsCc9m0
	 V+nrTOuB0yFpJzttYsVjqOqnIh0mqyvhHlPzfy18NPH/vmAjHlExwbqY3ogX6erz5p
	 JkaF7he0HqqNpCTO+h9qeBHGouCHeqB7sbGyALn6vq/hhimJhOOlmMlMPF8deRqOoi
	 UCMJPvhQ3KyRK8uv6I376h7rxFj1+WfbiGNBZu0YNzQc90exMaC9DQ4m4AkJDQNLrk
	 1+Wfji3OnC4hA==
Message-ID: <sashiko-outbox-269896@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19 15/20] HID: asus: identify XG Mobile stations and
 bind the LED to the reported model
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Benato" <denis.benato@linux.dev>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261215025046.275202-16-denis.benato@linux.dev>
References: <20261215025046.275202-1-denis.benato@linux.dev>
 <20261215025046.275202-16-denis.benato@linux.dev>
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
Date: Tue, 15 Dec 2026 03:07:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] HID: asus: asus_xgm_init() stalls probe retrying permanent
  errors
- [Low] HID: asus: commit message and doc contradict LED name in
  asus_xgm_init()
- [Low] HID: asus: unfreed devm_kzalloc() info on early return in
  asus_xgm_init()
--

commit 0d88218fb12f3a2daead32dd86c2ac83f1617797
Author: Denis Benato <denis.benato@linux.dev>

HID: asus: identify XG Mobile stations and bind the LED to the reported mod=
el

This commit queries the XG Mobile station identity over vendor report
0x5e at probe time and registers the LED interface only for supported
models (GC31, GC32 and GC33).

> Run this query at probe time to initialize the LED interface only on
> supported models (GC31, GC32 and GC33). The LED name is the model
> followed by the bus identity (asus:xgm-<model>-<uniq>:led).

[Severity: Low]
Does this match the implementation in asus_xgm_init()?  The code keeps
the existing asus:xgm-<uniq>:led name to preserve ABI, without including
the model.

The kernel-doc comment for asus_xgm_info_assign() also still says the
parsed fields end up in the LED name.

> diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
> index 757a353677b12..2e0ba2de50995 100644
> --- a/drivers/hid/hid-asus.c
> +++ b/drivers/hid/hid-asus.c

[ ... ]

> @@ -5532,13 +5749,47 @@ static void asus_initialize_reports(struct hid_de=
vice *hdev)
> =20
>  static int asus_xgm_init(struct hid_device *hdev, struct asus_drvdata *d=
rvdata)
>  {
> +	struct asus_xgm_info *info;
>  	const char *name;
> -	int ret;
> +	int attempt, ret;
> +
> +	info =3D devm_kzalloc(&hdev->dev, sizeof(*info), GFP_KERNEL);
> +	if (!info)
> +		return -ENOMEM;
> +
> +	/*
> +	 * The station reports its identity through the query protocol: the
> +	 * reported model decides whether the LED interface is registered.
> +	 * One missed transfer used to leave that LED unregistered, so try
> +	 * three times and wait a second between attempts.
> +	 */
> +	for (attempt =3D 0; attempt < 3; attempt++) {
> +		ret =3D asus_xgm_get_identity(hdev, info);
> +		if (!ret)
> +			break;
> +		if (attempt < 2)
> +			ssleep(1);
> +	}
> +	if (ret < 0) {
> +		hid_warn(hdev, "Failed to query XG Mobile identity: %d\n", ret);
> +		return 0;
> +	}

[Severity: Medium]
Should this loop abort immediately on non-transient errors instead of
retrying across ssleep(1)?

asus_xgm_get_identity() can return permanent failures such as -EINVAL
when feature report 0x5e is missing, -ENOMEM on allocation failure, or
USB disconnect errors.  Because neither asus_driver nor usbhid sets
PROBE_PREFER_ASYNCHRONOUS, this runs synchronously during USB hub
enumeration, where up to three attempts (each doing three USB control
transfers with a 5 s timeout) and two uninterruptible ssleep(1) calls
stall USB hub probing and sibling peripherals.

Also, returning 0 on ret < 0 swallows -ENOMEM from
asus_xgm_get_identity(), unlike the -ENOMEM returns for the allocations
in this function.

> +	hid_info(hdev, "XG Mobile: model %s, serial %s\n",
> +		 info->model, info->serial);
> +
> +	if (!asus_xgm_is_supported_model(info)) {
> +		hid_warn(hdev, "Unsupported XG Mobile model %s\n", info->model);
> +		return 0;
> +	}

[Severity: Low]
Does this leave the devm_kzalloc() allocation for info alive until
device removal when either early return 0 path is taken?

Because asus_xgm_init() returns 0, asus_probe() succeeds and keeps the
device bound, so info stays attached to the device's devres list unused
until unbind.  Freeing it with devm_kfree() on those paths, or
allocating it only after the identity check succeeds, would avoid
keeping the unused allocation around.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025046.2752=
02-1-denis.benato@linux.dev?part=3D15
