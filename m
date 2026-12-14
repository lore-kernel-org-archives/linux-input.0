Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280532;
	b=5NvCuslFLC8qHzxydZBcYlgwmkRYIGo+BmFfTrjHKUL1X1AVB1EvJOR81H/lkJwV3Dzv
	 SH8U1h5LawcPo0idLUG2+ajHXkDnK5rRFQJC4QlgT2JDsKd9/RdTleWokUgeNawYC3MU4
	 KgB7a2xXztzakK2jUk3+pmilEIsKbbKsRMXlHzzTLEoVycixg/EUViUWtZQB7IjnU4xi0
	 NE0tShsOOZ35RA67gVMBgV+1qQyepPOGnwM1GYYYEiGVl49bmcG+vPiYOrvfkZ1amOGSn
	 4fTH777GoEsZ4ulq80Ejr0oQ2G8gv+2VgVvoG2c9WbiP1BcDVoR61Pl1dqcMVRWgAuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280532;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=gviTIRhafLVtph0ETcuMPQVihO1+xFQi+ZNU9uFvzuk=;
	b=4eXvrBPZIpAA5UTaRSVa++9+3asUizbkTOaXfnYeMuqfTRYcu3l3MVPlzLPH5LmP/1Q4
	 z5a968LuRyGGNhjZLRdPFWMNl+yTJwNlsMemLSfsjEUncI0UhRCqMKi4e8JoBtutuq8oO
	 jPN7bj5jpZ1QoJ4sLHaeR7FRF7CXra1Zm3CGyX3i+l9HIAXBhe3Kb0rTI9VqgJBDdST1r
	 nwxNK7AWk6Hopgv2rpPujJp+1AHkzHaWWYVu5W016KvVgpESuh8JSQUVtTNbDBy0A2xdt
	 B7yfUQ20nMpLYtRI0A0nwn9ix6blw6Zs6ZTiqjhqeEw0aUUqwbjLrNZH7v99onKkg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONwJ5V60;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29B6606A31D;
	Mon, 14 Dec 2026 20:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONwJ5V60
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9C061F01564;
	Mon, 14 Dec 2026 20:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280532;
	bh=gviTIRhafLVtph0ETcuMPQVihO1+xFQi+ZNU9uFvzuk=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ONwJ5V60vgJUSpsmMGGC/qCCOM81IqTPWW6vCBU4Qn7RHxbBTn8gGGpqObOYRGS/M
	 RQMNvnYtvcprWz1f+gnZ3fECn0XfND1O/0q3SYW1w1U6+1srFmH3+MjV2N8EnL3kgw
	 88PwCnuLvYMJV9GUdUQDXcyc50zuQGJLz2sI83n+lmt5TrB5yiriyeC01ODoWGwbgn
	 0zzIGuJOw+3xVA0tAxsPaYfJfgOLaDUg3EYX6DC65omk6rAPMRKDGT1RujtvRZIBLV
	 nd0J3SapMiw/bkFpQ1T9VnQNZ0Z1CvzHfPHHF3DGajH1p43T5Lpbed2BG0k3dBIj7J
	 H8Bq44y+xMLJQ==
Date: Mon, 14 Dec 2026 21:35:29 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Matti Paksula <matti.paksula@gmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: multitouch: handle empty feature report response
 in mt_get_feature()
In-Reply-To: <20261206100347.6-1-matti.paksula@gmail.com>
Message-ID: <oo86o694-s156-4028-22o0-75ro62518770@xreary.bet>
References: <20261206100347.6-1-matti.paksula@gmail.com>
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

On Sun, 6 Dec 2026, Matti Paksula wrote:

> When a transport returns 0 bytes for a GET_REPORT feature request (for
> example, i2c_hid_get_report() returns 0 on an empty response where
> ret_count <= sizeof(__le16)), hid_hw_raw_request() succeeds without
> writing any bytes into the zero-initialized buffer allocated by
> hid_alloc_report_buf().
> 
> mt_get_feature() only checked for ret < 0, so ret == 0 fell through into
> the report ID validation check and compared report->id against the
> unwritten buf[0] (0), producing a spurious error:
> 
>   hid-multitouch 0018:2C2F:0035.0002: Returned feature report did not match the request
> 
> This reproduces on every boot on a Lenovo ThinkPad X1 Carbon Gen 14 with
> a Sensel haptic touchpad (SNSL0035:00, 2C2F:0035), where fetching the
> Win8 certification blob (feature report ID 7, usage 0xff0000c5) returns
> 0 bytes. For an unnumbered report (report->id == 0), falling through on
> ret == 0 would also feed an unwritten zeroed buffer to
> hid_report_raw_event().
> 
> Skip the report ID check and raw event dispatch when ret == 0.
> 
> Link: https://lore.kernel.org/r/CABE=HBmmH_88d7CVhehXUV-DCCNM=Fepqw_s7i67xtA_AVFm8w@mail.gmail.com
> Fixes: e716edafedad ("HID: multitouch: Check to ensure report responses match the request")
> Cc: stable@vger.kernel.org
> Signed-off-by: Matti Paksula <matti.paksula@gmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

