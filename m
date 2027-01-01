Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763431;
	b=lEZJdrFLS30POaBde5R3rtnY1FAisyyVDN+Q6DgffT89fztHWLS4pvBcWYqhni7tdE/h
	 9kaOeoTnn/tOJY+kNMzrRISrGPLqlBYugHumDCizBr2YMYoVCf+6HMBlwZEf6EP9WItmw
	 qm6G2iFs3ccPNTt0jV2WCFw4lw+SyZmv/2ZWyzxzDh2TVHZ7eJyAy7TpOBmz4laEqbtDM
	 jSLMtDf4SFawCDVfWkQ7BrOevtQETSZh1yfukx2Y2kReB6agUeqIauHGx+DFJIKoOa3Km
	 V7B1HDRQ5AUIF4tpoBK8vR7TK3bTLPAqOCVt1jXF/PkMC0siKXWC3peVcdtJSP9CEYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763431;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=88tkh0QhzHkeQ7y2NKB8t+sBT/1vWgroYwSCIbX6wdQ=;
	b=eogW3sXVjkbK9M1iG76V384n8qLJrtB/pxGoHq5V+68gSYiMQtph1Umq+L68VSe8S1eP
	 qvVt1WjWMKJW2eh8Y1Gu+qGpF39sYFlzLHLc4HGjzz9RAC+apwQV4ocQRAa1euRFUXU9i
	 3K9ELzlxnySy/HYeFBVhLPgbYHN/oTb3iQstpCqKQlGKEzhfqA1JCtpP9fFVLzg1U1OSw
	 yLi3BfYNS9LjYv2RLNJLLJsw+VI2MjtmRKa+dIai++QAG2Xe1AfEWnMnMSYYwv1DIGmuM
	 XPNyUchC4fWZRrd2aWWKzt7Qu1o3vze82VkUephZTR4MvTjc1YB66zvjJQY+7fOQPgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKgnSLZt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9B9606A31F;
	Fri,  1 Jan 2027 00:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKgnSLZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE281F000C4;
	Fri,  1 Jan 2027 00:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763430;
	bh=88tkh0QhzHkeQ7y2NKB8t+sBT/1vWgroYwSCIbX6wdQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FKgnSLZtVlA+ySciWNzQ2+BZ28K0KS3My8rc7oIc1nrXuVENyHxsogj3LaTCn43JQ
	 MPPFmQAND/tS2LcgUCF4ltU6x7rgmKt8oJ9Ncmgz+1+3cMa/kwSmIa6hefn65OP8fF
	 Yq8w7M474XMiv9TZiwVt3vHLcSP43FOf5dnTHaofC6wcUNunj3DSGT3LBy6EHJCAht
	 8iT6KbWUPk8kUcSOx8p6C3HJ5SJsOD4BQ0WGjojmzTxLdBzEFi+1lTLW0R/vDWKZtM
	 Ty+Mav6XQVYyTv6cjmPy1GF4y1RH+SJrWt4OY/ssiuJbJjRaL6erXDs+sjVCs4Brqe
	 KvfkHrK6Ln45g==
Message-ID: <sashiko-outbox-294385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] fixp-arith: Fix overflow in
 fixp_linear_interpolate()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mikhail Nezhinsky" <mikhail.nezhinsky@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20270101-ntc-wm474-v1-1-fee10c8b1ae1@gmail.com>
References: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
 <20270101-ntc-wm474-v1-1-fee10c8b1ae1@gmail.com>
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
Date: Fri, 01 Jan 2027 00:30:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fixp-arith: extraneous Fixes trailer citing unrelated Samsung
  battery commit
--

commit a9cb08194c3d197901c2d94ed98ce3d457425a55
Author: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>

> fixp-arith: Fix overflow in fixp_linear_interpolate()
>
> fixp_linear_interpolate() multiplies the two differences in 32 bits.
> Two callers have tables with larger products, so they get a wrong value
> between some neighbouring entries:
>
> - ntc_thermistor multiplies millidegrees by ohms. With entries 5 degrees
>   apart this overflows when they differ by more than 429 kOhm. That
>   happens with ncpXXwb473, ncpXXwl333, ncpXXwf104 and ncpXXwm474 in
>   parts of the range below -4 degrees C, depending on the sensor. The
>   temperature is then wrong by up to 10 degrees. For example, an
>   NCP03WF104 at -29 degrees C is reported as -21.9.
>
> - power_supply_vbat2ri() multiplies microvolts by microohms. All
>   voltage-to-resistance tables in samsung-sdi-battery.c overflow in a
>   part of their voltage range. For example, eb585157lu at 3.43 V while
>   discharging gives 388 mOhm instead of 203. ab8500_fg uses this
>   resistance to estimate the charge.
>
> Do the multiplication in 64 bits. Values that did not overflow stay the
> same.
>
> In ntc_thermistor the same product was open-coded before it moved to
> this helper in commit bd56c1e9603a ("hwmon: (ntc_thermistor) Use
> library interpolation").
>
> AI agents found the problem and prepared the change and this text.
> I have read both changes and take responsibility for them.
> The old and the new function were run outside the kernel with the tables
> of both drivers. ntc_thermistor and power_supply_core were compiled for
> x86_64 and 32-bit arm. Not tested on hardware.
>
> Fixes: 8d502ef682fd ("fixp-arith: add a linear interpolation function")
> Fixes: c8aee3f41cb8 ("power: supply: Static data for Samsung batteries")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>

[Severity: Low]
Should the second Fixes: tag for commit c8aee3f41cb8 ("power: supply: Static
data for Samsung batteries") be dropped?

That commit only added static battery tables in samsung-sdi-battery.c and
did not touch fixp_linear_interpolate().  The 32-bit multiplication overflow
was introduced by 8d502ef682fd ("fixp-arith: add a linear interpolation
function"), which is already cited in the first Fixes: tag.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-ntc-wm474-=
v1-0-fee10c8b1ae1@gmail.com?part=3D1
