Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050035;
	b=47oPaYYju26Lj03nQJPE2mfNucSdCWkyI8RJ+EtVi5jQaaI9AeN0rF+TXfVPZk9e4D2z
	 Y7V9r/Nue3tdOP7bhE87bOd/irB8GscKSX67t83QLO14IMtYYIX7ptONPemDJvqzthq64
	 efnqO9XwK/LBJfV1uS8ewucBEB37ruMaRqy27cgPyEOxvaOEVVfIzY3aTV91ErwkTOkZJ
	 hATx90QzAwFaZbtpafDCCK4ltqvBXSfkVibNbSh72JQUCh9k0EkjhGRrW8i6kDuHIMYiP
	 yqOcPo2rVRJ9M+Khn3maAEtOSmnjEddCF2nU5NR9iXcTaXMq8jqZY4ayoUoZa0LGGOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
	b=4a4LykRi0q7Gqe1z5wxXnzUaWfPv66PShJSYVsVFwWW3rA1JuJ/UTBFqFqO/V4+uG45L
	 YaRJTn3oJZ7KE3hWmaZb+183DlN/+EWIQwL9d3rPvdxXjwUFNEI0VF55JV/77PgLOlnsk
	 /yobw3R+ovaOO1PApryypjNi1ifrrY0jGI6/VvGsid/ReAjdIwLJsLPEsQlgPKlKkqhxC
	 roe4pK338L/+RV7pNVY/+5j28R5dbVOFAm/IRnrqBokSWzNB2aHRzeA4iKfsk2Qh+aUch
	 B5uNQxTRaGrc3Gj3yZP4l83rk9xeRoR10n9tgK71U5+wubiw5KB3blll2ZWBnYkjbmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA1DdYF9;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2985606A333
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 18:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2985606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA1DdYF9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4110068eec.0
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 10:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050034; x=1798654834; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
        b=iA1DdYF98TGzu6+mvFwjPIXs47cSyLuyUllkI3emgEHTfJlcneNFs+dAQLOmKEvclM
         TM59TR9aag6jIhkkyxHi4r14weTfS21SsOoef2PicHWSDC+q3dEHAtHgCltjb0m3cHt2
         JYngg1rrbgLZBHh0oRkc3wllYj9T0Wf2Gp89oWVzsc5eeJGHubbieE9s7nWiLajFdY7d
         5oZ4IiNv/eCq0a1JoeMM5potDnMyErATF5iWH+x4PxkNRdmEIzf7Y9CihhErraDWP5jf
         waVnlWOHXMbSrSn+9cg2O2S+Z9F7FlPVfTmXGNRs5fTyPuaQdBSg0ofPQUl9Gb/6+csU
         Sl2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050034; x=1798654834;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
        b=mLBT4NWiyFgMaXwTyfHHV2JATRVomEbwe3vx4/PyqAXWB7MwppKyoSJDsj5ebbkQ8L
         AV/IVkXUJ2MzaHEnJBGHkXDghMAkCMdsfoWUQrckqOCLAox21MBHzAcMAG2onj/E/4Ba
         aWnujF3PzVy4AJT7Yu/k2h2ZSK0KbCnsQWqglPlr16vf62QwXobsfFCH+2oIbYbHJFZx
         ihXVEGKVW5oJ/GpIjb+YY04oqhHS9gXR8Rydc+6Kh/WSCQgelAqzHY2SGQg38rHeYhCY
         l/qE1+fhyccUV8l0V1kUlrLvOdojDsg5cKVLuFx8aPzcJtlERHtqxE458PCt9rYjHYkp
         qcNg==
X-Forwarded-Encrypted: i=1; AL+hErHNnO9K+eiNoWUygv/OxVVB3U3O5Ldh4W6cE2ADUJLCEo1w4SGjSaWWEa30NGOYgGNp2uXGWb1QfjMEAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXf3JGVgp31Y4Xzv8TQtS3vWE0PNqqVcohwsoD5LEO2Kh28+Ma
	LndujacjkdtYTLg2mAX+wABfa1Si8J5zit1xa1ZzzJYYXyHhFCPmcSO1
X-Gm-Gg: AZFdTZfF/vDKAsRRPUGaYoMzYIssG9UdAqIww3Kyk2Ukykmv0TnGNTFnIUL1lqxSzWd
	zMu8EVj5CMgg7PPYzyyBU4q4WD3m+CYVw/P3o7L24xbqfz6nT8MCgjfbA0L/JYu1uB0XAkmnLXK
	hG9rLtwJrGItdRmPAu/VKe3cQNtJC7PITn2FnBfck83CLTEd9Z4VrAiK+LAzlWpTEPcotFAgEW5
	/dPMiAVexDHuDQaHLkczdT87tZnqnp7y4pW/mAPPr7nYQgQR2QJJTc+AAP/Lp39ebZq2vMDZmUs
	daTbfixG+GB3OTHrM52ND3NlEBw8I+01zgR0G61afHpOng7mCGy6ZYkl5szTS+nxpc09yx0p+p/
	e/q1+MhCkkjam+Co5ucC3TXpPkXja6ITev/uqVNtVfYCrP1Upv5QTfyi4kzfKgVPKO49XgFV2l9
	7skcq1dFh157DF4HvC0CFmTdS06gX8GYZOtN51nhTkRBx0rlEZLqPwH7hevj8U1uO4gVoY1nrSJ
	AQuGV3xSWFRDUnjkr5Xb/SKnKcXnSy8iLBNWfXufsDvwDP+Chl1Pox5oV4zNb4So7HbrO+Fmylm
	OQGgSQ6AV6FUYh0d1u0/zKeEqLgbaZNMa3YGoKVyab8P87lcAzSO88z3VnFox9GQDipE5V+W/+A
	IyqyHWSjRpeuaqvI6
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr8244397eec.4.1798050033817;
        Wed, 23 Dec 2026 10:20:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm43362151c88.7.2026.12.23.10.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:20:33 -0800 (PST)
Date: Wed, 23 Dec 2026 10:20:30 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Elliot Tester <elliotctester@gmail.com>, 
	Marko Friedemann <mfr@bmx-chemnitz.de>, Oliver Schwartz <Oliver.Schwartz@gmx.de>, 
	Steven Toth <steve@toth.demon.co.uk>, Franz Lehner <franz@caos.at>, 
	Ivan Hawkes <blackhawk@ivanhawkes.com>, Dominic Cerquetti <binary1230@yahoo.com>, 
	Adam Buchbinder <adam.buchbinder@gmail.com>, Jan Kratochvil <honza@jikos.cz>, 
	Christoph Fritz <chf.fritz@googlemail.com>, Pavel Rojtberg <rojtberg@gmail.com>, 
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/5] Input: xpad - flush presence work on
 xpad360w_start_input() failure
Message-ID: <aywQ6qp7P4hUbu4D@google.com>
References: <20261223152259.2165114-1-lee@kernel.org>
 <20261223152259.2165114-2-lee@kernel.org>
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
In-Reply-To: <20261223152259.2165114-2-lee@kernel.org>

On Wed, Dec 23, 2026 at 03:22:28PM +0000, Lee Jones wrote:
> xpad360w_start_input() submits xpad->irq_in before sending the presence
> inquiry.  If an incoming packet updates xpad->pad_present and schedules
> xpad->work before xpad_inquiry_pad_presence() fails, the error path
> kills the URB without waiting for xpad->work, allowing
> xpad_presence_work() to run after xpad_probe() frees xpad or leaving
> any input device registered by the worker torn down improperly.
> 
> Flush xpad->work synchronously after killing xpad->irq_in on error so
> xpad->pad_present stays synchronised with xpad->input_created during
> xpad_resume() failures (matching xpad360w_stop_input()), and run
> xpad_deinit_input() and xpad_stop_output() on probe failure in case
> xpad_presence_work() created the input device.
> 
> Fixes: 09c8b00ae3e1 ("Input: xpad - handle "present" and "gone" correctly")
> Closes: https://sashiko.dev/#/bug/linux-0c0def42-a340-45bb-860d-c99ba757f43b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
