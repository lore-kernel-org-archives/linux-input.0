Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281155;
	b=GUp1ZeX6YWfFg/QvaUa75McKku+dqb0637zkwJ3ISI7wBXgHU7wp1zqAEpDO7vzgCTw1
	 kF5ybWY+AXo5Of8oXpnCWetr7vB2rHMCS46Q+1TvKw2JLaDALhsZDBdT7/Pb7tQmnIvnT
	 BLIVcnbrqKtO+zvIel37XGZIjIWn64gejE5WyeZ8zcrwx5pKTe8kDI9lRW9IVw9x9h8f5
	 MQrMYc7MtAxNLmSKba1/L48Xo3AuI/S3wIejIDi+FNWm0D9HEjyX82o5oC8n6uscXDAnr
	 167nY547WwIK+B9jyPqzne6z0x3DgI/u8ummTodFx/h7xIo7lQK0/YTVXkRxjK9R7gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281155;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=wzFPXt39LVnnaqecOBHL1AH325qGhx83nYrXjrpNRLM=;
	b=MnHJ3QRKL0k90yoKfTruM4buDLLF9tD92K4tU4wHKBk7kPUUTakxJalI3igkVVHyUwRr
	 StJsMNSdhcsyCLNfybcwWfuuaEJ6g2SyR8w51zGcTLbqJGPiHVJsQjPLvHawKLtLwZoqg
	 B21bPbNBk+RXcopWODnWU/ZCKrtuuOjSH3NiDR35zl9uKHGstB7C1sLqnzMUSm/6nUnbb
	 FRCePy+tvz2WvBRMtPLFhUJshJvPE0lZTjy0/inwpGVfmfWblc7yL74Fye8VHSoaaC5yS
	 /B1MNbcwqtvZhlfPfH/aC4J6CKkGCd3d18xM0awAOazJ5ufg5m4zIN5+HSA0lhR9pFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i9iWKG/S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F46606A33A
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 20:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i9iWKG/S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA701F00936;
	Mon, 14 Dec 2026 20:45:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281154;
	bh=wzFPXt39LVnnaqecOBHL1AH325qGhx83nYrXjrpNRLM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=i9iWKG/SGYhwXoRv/g0nBRrSNKWNbJnRNQTC8incodXqs4iRJx5QipdPrGKo2G3Me
	 ExjkFMnyaI4YJxTzXv6rj1gRWUVD4WOV6PQnttiYSoEGEOnTDmHRuh70OGR9BGlZHx
	 GT+KYWzN7doXE1zWuxmJl/shSfZuo28xdDnM+emW0iqdqRsd/2ewCIS8//2qXAMHfs
	 LjKbOooULw2y1KqWGeA9wGZOMa58DDT5fGXKp7P09qKSUYqVIzlstLFCvUbncYDZWX
	 jx4lyUGheKz4oWnanh9n0fk23joiy2vLPdB92m5A6Yc81e/fQM+TOCABddwL18i6rA
	 iua85jv4FazHg==
Date: Mon, 14 Dec 2026 21:45:51 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Maoyi Xie <maoyixie.tju@gmail.com>
cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
    linux-input@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>, 
    Zhang Lixu <lixu.zhang@intel.com>
Subject: Re: [PATCH v3 0/2] HID: intel-ish-hid: Size the buffers for a later,
 larger response
In-Reply-To: <20261206-ishtp-hid-buffers-v3-0-1dff00637cb7@gmail.com>
Message-ID: <32nn2543-89s1-5n7s-0524-p46625npoo72@xreary.bet>
References: <20261206-ishtp-hid-buffers-v3-0-1dff00637cb7@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sun, 6 Dec 2026, Maoyi Xie via B4 Relay wrote:

> Both patches fix buffers in process_recv() that are allocated for the
> first firmware response and then reused for later, larger ones.
> 
> Patch 2 now allocates MAX_HID_DEVICES entries. A count above
> MAX_HID_DEVICES is left to the pending patch [1].
> 
> The series is now based on hid.git for-next. On for-7.4/upstream-fixes,
> patch 2 conflicts with the older devm_kcalloc() call. I can send a
> version for that branch if you prefer.
> 
> I used an LLM to help write the harness and these patches.
> 
> Changes in v3:
> - Patch 1 is unchanged except for the tags from Zhang Lixu and
>   Srinivas Pandruvada.
> - Patch 2 uses MAX_HID_DEVICES instead of U8_MAX, as Zhang Lixu
>   suggested.
> 
> v2: https://lore.kernel.org/linux-input/20261125090633.1385386-1-maoyixie.tju@gmail.com/
> v1: https://lore.kernel.org/linux-input/20261123092816.2200718-1-maoyixie.tju@gmail.com/
> 
> [1] https://lore.kernel.org/all/tencent_130404E5ABECE66E8D0E70D8E6892C751C0A@qq.com/

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

