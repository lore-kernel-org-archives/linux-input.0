Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105244;
	b=b5GBU2jsIVsaZ40cEZFdVTlZw7MI/7wr0Ctw4HOMOyiGJJVF86bHpGE8XrIAO4/dKuTR
	 RTIWoBI6HecOKBqNB+1eChnJKSd9SgY7wclqcyV/wquWt5wAaPl9Lsszw6vr7fjq1VeRC
	 PLPtB2UmQzMLCKrNnaGSy3X2Lw9CgEThNZZr2F1TMTm0B+3Z7Q3IFSTy1O46KQ1QzQp6W
	 Md0mW9F0sEtG4uatr7wD3046rSNI2VeLqP1LKdZvN6kHy5vl/Hr4Zt2zW/Br+9/6lEYl+
	 B1WAWR49LLOzbZyX7QSPCu5i9vf5YWq1ZAyEParfUA/SyEJMSUQwhajsdg5oQMLdirQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=IwfAC0tLEw/cfEGHPMCg/FO6QqyeJ1CkeVD4a05PRGc=;
	b=HGtrb96DeFWwFrzvcdabQSE/aGrI8SCG9EdhYy10L9Q9cuP0X31DJXsEXtSaNjvwvMlz
	 iRHs6DZa5xMxKp+dRma9gVBURp/sbX4gZloKLbZ3M5iXkGcOBxqHuy7O3JZ2EIEaHzRrK
	 YQ8IjQhlDV+RGi22M2O7NOj5CZMYp5SxbA9LDuRueuZAxT0K2Tzij15oSDeX1hOFrC0lJ
	 dIm3XdqfolpN7V0Kzy+Q3vrGQZmWMwZs4WcDGRLYo5HQ5u92dX03mzK84fw5NscmXEQDX
	 MPRJzAfWsPtINawMyYHXuzxE562TLN1JGQK9zmv0JeXDSp+bE/KI7LrYNdd9BaEwd4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUmvTgwd;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92849606A31A
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 06:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92849606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gUmvTgwd
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-380c28f9e35so12208583eec.1
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 22:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105244; x=1796710044; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwfAC0tLEw/cfEGHPMCg/FO6QqyeJ1CkeVD4a05PRGc=;
        b=gUmvTgwdEAliGNve5K7Y8oRo4VTSju0X8K5xbDM2Gi7E6WaUD53L3zwAIH21n3w6+M
         iA/0wb1Hwx5Pt98i5Haey5X46DxJBKtXD/cGjvYi5w+vy6cK7NPqjCa6Hp1iLGWEw/tV
         mK8BgEa5hzO2IAmwITFByER9ehEMiLnPi6pWF2B2KWOV59aqiqKiVq+pIdjtU2mKMLq2
         0prQ6RKa8MubyKebtA/CD66MroTd/di8eRAmKw8fyHGbDffiKyyW6tEA+MVd6lr7LvMQ
         j0D/GgqVfn8opotlHqSy3maCc39bga1dgzpcPrlpXBfazw+8K51/GE7wT8V0SHjqX6bs
         aJtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105244; x=1796710044;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwfAC0tLEw/cfEGHPMCg/FO6QqyeJ1CkeVD4a05PRGc=;
        b=Z/d2tPFTBfzhB7oJTFp0yLrS+NyGBDW6Lf5OJ4nKQrlgF13hT9ZKVUVuO7UuTn6Ixf
         k7AgSc8S/snKTSu0hB/Oc8scJSrGvYDYT9hEhJ2lmM76gXJ+yoemUusbfv+7iilUHI7n
         1pMYmzaaLUKiRPmF5EjfSCW0ZHiE0jwinQdcsXT1JAIptyZJRD0OsqVR7qrrjjnpus2o
         PJZ2cW6hDcXnxxjuygASULZ2PbpMDjOtGagBV8KARy9nfoeQVNKQ865MjdQmyDsRPLWH
         cjqjzpSQ3SUNSDqG3yT2cQCJs2z5GvFjEFRzMz59oe5klLV/TeSXDAYe3MLLIvFC3yTn
         xBuQ==
X-Gm-Message-State: APuU4Z+qCFhHDs3Zyt8PRoJw9bgnEjPALIBeL3JoVPmohXsMnYvI/Cwe
	lTRkdl+UcOT88kj1/+0e45Q7hLlgjJEqTtiTGEYiFjYwjtxaBNl6p94a
X-Gm-Gg: AZFdTZfCY2e4kpLhBROWi6mnv2QY4xerwmM6M5GengCS4WkqrORjE42g2z0x5umDYwL
	P0PzBHUc3WLfaMs+/gl/hnBdl7pJa/1qSqqWHizSNJh6K04FJ/A1wbX0anycWEP/5WxWPVe0pXS
	/gcTQHIBWC5qDMdumt7NJuCtUK+tYuOGSmglYasjsQIoBMT8NCRhE/meFcQfpyt5M7lB98SM3yV
	8+1jhnrUc/k3+MPKQOReJhNSKbWubX++Gjquv5WMejTraLUbAM+jm/fhlmS3eboN84yF80TjpNP
	u0ctEOXQp9xtrLkYrK9dOCoqy0T7ONw4SlSWcv+T6MXZzaFZizguk8uBal73XxXDRUvxJ3sM70/
	ppt9a5MhLwE7MksHRyT1Rnc1uaFpEU0+slWtrmXMPZcK3J2ZNf5r2RZjGvKz944shPLXamn8+kM
	yVqwItktzxlOSe1+YZl0kugHK4o0CvpplMhALXJoHDR8jTxGw9Q5wSaKESJdd9bd3n6nWHHfbE/
	O52AoVDBeGagFmMynzOwtGGfCIZx9A4TRUa6qOJ0/fvJTytW8/hgZn8MRx/RXflvmttcEnnEbmv
	X/NuZbZhu6RMZMDxi3XRj1SITXFE8gHiwGecAgS7Kz3TMFYba22awrFiAUWDIXU4WGKaKw==
X-Received: by 2002:a05:7022:1504:b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b56e28a3ccmr27821427c88.9.1796105243648;
        Mon, 30 Nov 2026 22:07:23 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm127703172c88.14.2026.11.30.22.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:07:23 -0800 (PST)
Date: Mon, 30 Nov 2026 22:07:20 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Cong Nguyen <congnt264@gmail.com>
Cc: linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] Input: psxpad-spi - use devm_pm_runtime_enable()
Message-ID: <aw5kFZ9j0eaX4LVz@google.com>
References: <20261201041842.3162217-1-congnt264@gmail.com>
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
In-Reply-To: <20261201041842.3162217-1-congnt264@gmail.com>

On Tue, Dec 01, 2026 at 11:18:42AM +0700, Cong Nguyen wrote:
> psxpad_spi_probe() calls pm_runtime_enable(), but the driver has no
> remove callback and nothing disables runtime PM on unbind. A later
> probe of the same device then calls pm_runtime_enable() with the
> disable depth already zero and warns about an unbalanced enable.
> 
> Use devm_pm_runtime_enable() so runtime PM is disabled on unbind, and
> enable it before registering the input device so it is still enabled
> when that device is closed on unbind.
> 
> Fixes: 8be193c7b1f4 ("Input: add support for PlayStation 1/2 joypads connected via SPI")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

Applied, thank you.

-- 
Dmitry
