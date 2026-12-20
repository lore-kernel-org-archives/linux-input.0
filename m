Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797746152;
	b=Tb0FmQF0jRLW1ClCGxaKs5rPzhAAlm5jnPkZu89+EN4XhmIy7zAgm9YX89FuiKTeABW/
	 mSEeQyG69e9Ppcbl4ts3TRNiuFV+2JgFxKn/Myz17WCHVc2FHG+cI5jfH39Ji2OsZ0WDH
	 PYz3NplcdnPWYfbZEMOgdc8GtC6N5UmpsdKc6ZbeK0IxoTQnmA2/lWeW2MDvV1ecBkyiM
	 2LB4PSjX4Uw9KQ7+so5ca3V+qGDYp8zPNP6bip8m7j+wThSf3MXIt21e2YunuYXjJ6Us/
	 Pni1qfHO2O/yLgY18pv8rqNd1ZhC79gq+pl+TrY9KYGk8LAONjILQIYqiJfJBhKi96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797746152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=DHwXzGW57cbb1fN1EZPApsWEXnGwsf+JOWSyDbDFtGo=;
	b=DuTaWFblYbXkfiQSIaqtDTgp5t05Otm/2U13c94zmyU7Qw+UMI1EDTTuYo5VZ9Dsggj7
	 cHbLrgIFQkTm7hhsnjK+vu3ybT7iQHpX139RgEslM/tLiUh7DnL1phVVsAizEEKlamBrI
	 obu73erfICMA/sXTCnAseGkJazZSBLTyC7BDQXDlqC62quLuADIPQlOsEDtTz7pnn3+5v
	 SFpE0q+eDVEnhs96Q/VvYsFpBLc6/S45VlwB82oV8lAjOm2Zy/Kpbdaz3O474M/AsATxH
	 v28jKxXsHXSn9DzUB+l75x6BiGeqPUv24kVA1/yITI9qGhpHDbziK/uAA78RRh2NhAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7PGj5mZ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C425606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 05:55:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C425606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D7PGj5mZ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38ab585c86aso112126eec.0
        for <linux-input@vger.kernel.org>; Sat, 19 Dec 2026 21:55:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797746151; x=1798350951; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DHwXzGW57cbb1fN1EZPApsWEXnGwsf+JOWSyDbDFtGo=;
        b=D7PGj5mZ8jluN4xQXv42mDxyv0+bZOu33gqP0NTS6deqFTQ5P8Zphoc3LBacSTnn5V
         v84vppNQWTT9mULjcQpsZSsEIKCyhlh5GmWBBvi4h6hRRw2VC12ICdA6skcNShL+/XH4
         IWD//Ch5oSHD83eSG0HJLxdZlhLmie0iQFPrDzuBusD44kUQbaL6zU2GM5nxHhbiOD9k
         Ig2M6L1jQbWC2A4tSVFDTqThOv0drAxFumGvCMm/WNmG0zfOwJuffou18lYD+GJb5Gof
         46WO25uM5m+7L1NenvQBwG7dsKhYNuquTbGSePV3jkZ0+lv54rf9E3VOMxLoACr4EbmW
         33lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797746151; x=1798350951;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHwXzGW57cbb1fN1EZPApsWEXnGwsf+JOWSyDbDFtGo=;
        b=ILijJxG9JS27j61tvwx08h/vZJYbBfK0zYCaOoA5hZm7cnPc00oYp+Q98H9AnbOTNC
         Tj6QGUMll6FKnNIAhQEmaGHlgnGPIqVZQ2HuKDQvkOGlfOkAyH7MFQdcvuhdbJe2sW7p
         yvByJr/wyKLQwTMvfrdtqt10h3wh5eLSCTgTgcknzZODSsQ0HIsBsk8IL2qWqN9UFMRZ
         xnkVayXBNN5+Xvtc8+Xf1dEDN0eqVxisJwz2CO5LvrOjv0grDebbwK0OiBvMv5ifsQ8x
         UN8y85/+v5DpPph1ukGU3uOUOMI+kooVz0qq5PQhFuV7ZgSinUsA/x/7Vf8IoTIO9uUR
         kMOw==
X-Forwarded-Encrypted: i=1; AL+hErGsWvA1MyblBTKpisODslZ4Vsv4sqsSVf7ZsPHxRroKm1AoybDEttxEVVNumpGkRvDZrCeONO7N5yToTA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFk5U1zI2ZgZ9r6twro9IdSdmRtHefMY2OxpPCNkS1taKQrGKu1
	a7GtT5IwC+YZADCyoav/ENb/at+sS4+Ea1Ph6s6Od+l4vNTLkA4nCB8f
X-Gm-Gg: AZFdTZfaXvUoaCBU57vERoTdNVnyr6SJm0Vp62Zyj67g6p4+YxEmo3vO4U35wHQA+k+
	lZRFIPR5lgrf9gHdBSWQgorksvUcX+XN1a/4R0QPSMSg8msGP/tsrtjhPmYasVlC6oNL3xrECBz
	SOzlKAyWKHEFaBmmhtC8mCb+p4RgUdLJ8nZfLV8nwdOVNUBO3ey3KPoT+t1ImeUVpTEXDQ+Hq9P
	4tWF3wejPcECYafwli7WgEdoUVA5poCh5lskLW86tii4NMXZGONfj8Kvv66wJ8TwCSCnQi3YSZa
	GXTUDzbIPvmCI9OLZh0pllOVVHcjGSV8kZvb5e4NWNLy4NAhbxyMjDZN/uKlv4axW+2lanCpiWp
	7lud74nhW2Osqpck/XrN2LdrHii+arbBLcI9vpjnmtcpkEqf0hYpDdtRKWBQ14R+HRxxb84JMWN
	0EnTZqcVnwcXeJG690iWWO+ffC0ohd2h38GzvyZtPvkXaNgHSUruTm1Rn95jsoMybWSNS0ZNmgg
	6+0piDODJZ4Vbgqbyj2sKiL8pdAW+/NxSEHaxVuPf12Q+jFFv+BJeu0Qp5hvCi8TzV4Ul8LpOJI
	KnH7RALtuWOtAgplQlwRyRdPzPAp2CUyDTjIOtlOqwXPWcq528GHVQk73kw60rh0VcF59iPudzv
	h5XlQKdkHD+NXK+XxFg==
X-Received: by 2002:a05:7300:3b1f:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38a9a32f131mr5601825eec.8.1797746150948;
        Sat, 19 Dec 2026 21:55:50 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:6d70:29a5:31e2:f246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fe9dfesm11645044eec.2.2026.12.19.21.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:55:50 -0800 (PST)
Date: Sat, 19 Dec 2026 21:55:48 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: maoyixie.tju@gmail.com
Cc: Hans de Goede <hansg@kernel.org>, platform-driver-x86@vger.kernel.org, 
	linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: silead - read the whole touch report
Message-ID: <aydt3XxrWyV-L78g@google.com>
References: <20261215-silead-touch-report-v1-1-dda48792bd47@gmail.com>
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
In-Reply-To: <20261215-silead-touch-report-v1-1-dda48792bd47@gmail.com>

On Tue, Dec 15, 2026 at 01:10:30PM +0800, Maoyi Xie via B4 Relay wrote:
> From: Maoyi Xie <maoyixie.tju@gmail.com>
> 
> A touch with eight or more fingers makes the driver report touches 8
> to 10 from stack bytes that the I2C read never filled. With
> CONFIG_INIT_STACK_ALL_ZERO they appear at one corner of the screen
> instead of the real fingers.
> 
> i2c_smbus_read_i2c_block_data() reads at most I2C_SMBUS_BLOCK_MAX (32)
> bytes of the 44-byte report, and the driver ignores the returned
> count. Touch 8 starts at byte 32.
> 
> Read the whole report with i2c_transfer(). The bus transfer is the
> same but 12 bytes longer. The vendor gslx680 driver also reads all 44
> bytes at once. The probe already requires I2C_FUNC_I2C.
> 
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under MemorySanitizer. Not tested on
> hardware.
> 
> Fixes: 3197704cae5e ("Input: add driver for Silead touchscreens")
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Applied, thank you.

-- 
Dmitry
