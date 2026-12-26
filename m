Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323915;
	b=OsE9IF01oJqy52KDJjPtPhZ69suXGe/s24QQuQETL5FIzRD0nnES+6Hh5aW5F77uxFgG
	 PGg4YlxgdvzYFOBWz3KxmsbR0xadDrjWsl0kQZaL0DkmEVKxZ/fLUPGd9Zw500/eSr9ZP
	 PBBkZmX+fXRgxjXZ5JzcY61FKxl+Js/cKtngL2m4fJjbeTHfbHkvzst4t4p2GkF295baj
	 dmZhSm4I/159e+DyO/1lXY6MNLI/g5kvZj9EyukgdVnaL9afXXIc+ISzScxihTv1qvcOO
	 El5ukjH1xy4FU4CpVKN2gVo56SXDijeAbkXB4dg6G13VwloZDJ49AKeoeG3pstCyA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
	b=pjq/uUrJ0haCQL5rueuORZWg6gQkIxWqgYa2QDKTJdIro3p/6Fs6rLUXSOAoEojZ28Fr
	 b3HguCCeoD/eiKTEimBw6r/G1PdeVA+Y6PB1g76/U6AnzJr8J+PQgm/UcOqQZItGG2LDq
	 cWRzLZxBDm7ycldfOwu8j2tmjCEsrCpndHn36mwi67yPjvkZ0ZKYIlc8bbaW257Tt0THE
	 xOcuChZs7OnKXIib0GJldweJAPYLeC8hk35b9Ge1tifEBY14MaCNXWT8/LXsnFQ9xOtCi
	 UPCuJjB8k5PJ1hL5DIkh8ASwSHns1reI/KsRmza2hlGyBQsx6fQXkDkI+1q2aaNKkkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QuR/vh6h";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1FA6606A320
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 22:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1FA6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QuR/vh6h
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10032224eec.0
        for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 14:25:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798323914; x=1798928714; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
        b=QuR/vh6hb3gpis4bw7IMtAAu5x/gdu4MTloCgPyUtfmGujAlMoqHo+CI+3iYAGdbqM
         IgfCA6cZmqiTW0/vqgcMZf3rPeCEMgvPx2zaR9fWhsP+6iB9b43sKBf3J1p1y3WDoVlY
         A9jUWkHHJX4994+13rlbn1/0CdxADjmh1esuuIjCtXIKWuh7P6qwP9Z+6u74fm4CPU/L
         1kQA/lDr3kLt7vMy/hNq2oSsK9ICLBZ0H59wcoQvUgWblIyHPu0PwjY4rg2UGT1Zfiy7
         NbEO3Z0g9soMRRjV20C0Ahkf7FiXnGXyQf+zl1p7J7CwbedYUjfHVGk/GmWfXgeYmUxH
         hkQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798323914; x=1798928714;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uQ7al8Ia4MHliPOc09dmR7z/fJTsNPtRRaVB7ggudoM=;
        b=ua4vvmCXw48bDInd6GPEwp09Y3jMa1oFVpyYWMrJkQJK0Rnsf0cSsIjHDv4wXDB0Zj
         8htx+6Xge67j4MZBnYKS7j9w76XI/yMxWfcJeNxs2pEwiOmRjGjAlxIq0YjF4/j1b0wU
         O8fY4mNCp6KHkna+9BkcWfNUD5haNI4jJfDG/g7gqsB8EspcG2rwpxHBerdIi0ujedCc
         HyNIv0IWHsAu/Cthj37/NBjuhMJgu+jEx/OzAUA5mqVuwnsYPMiCGomWJG6O+9XqDqxn
         Brd/UdN4uKPpzZ9FDKBu1RyrtD4E5OnhuYWpJPlyfMKLNk9wW/AQ5gjaebQneML+krhD
         kInA==
X-Forwarded-Encrypted: i=1; AL+hErHgsNrshAUxEq6GMJX38o97Vo7Bzl5AjOHWdcMzL6WI3GhOyhqhlDIi3aqXKAnSlFG/Atuvqg+vOB/FAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRBVG03d3aEuOVS+YxFJAhwICbkRaYA5df2X6ImXEXl/sbzrO4
	Ecjpav35GYsBFrzCavFXJj1v42AzWgQi5MnvASjvzWvlHQZyrp5cp3A5
X-Gm-Gg: AZFdTZeDbW0Z6UQTvWCr9bdFhxPIxtnSXQXJ5bz8juQNkfOjfOVhSz2ZRctrd8W9BE9
	cyv4bq/nS6JqJWEeeihdwZLFPdzGMEDoLgrRZjgy3T+eKtbZ/KiZTskdClIdqdwmjTJDj2BkMnA
	2PEE70PRuPuU0bwfN5oLlCwv0yFStIA6Ms0IZgNuUqMK0bFLd50T3a0qfxm6IbBxXwllm1XoSFn
	gGAtERbNeCx4bEJ/WbDVhbV19yqKY9rkp2+tUkgtsXVVTdZ/z9N51pI2zBlGAhKIEB077zmv03P
	if7uvDJk1mFolWhA+7O2wTM/H6xGW0vf3QTFQBDh7cFV+yvNhvJtyoYdk7GPJ+ilThS7wkwcDSe
	RsgKsztod3KpEpMDqywVzf8et2K9mP8clHYabPmwLIW+HAxcXtFnOnitmN0qqRsQmLn8zzhTEve
	gZG/XHwEQHdevDv96Qlw5GdtW2RKCvXG5hFZ1e1ki478MMnfvpwW9OYa7AHau6gSCbFF+CRGH94
	QDIeNeOeLH9Z/vKkJVIS5rP6/bQbJxeA11dVyvdApqg66yeIx4p9rQl8NrlrMxrUoOgTlBnbHol
	oaq06Iv6H8alCRxsg+h17rMGTutlEY/IK3SsJe1IXooIaRXdE9OBKsawSLfF9UipdD9NLNbE29U
	ReWvYmVICXO5b9g==
X-Received: by 2002:a05:7300:80d0:b0:38d:9b2:6eb4 with SMTP id 5a478bee46e88-38d09b2715fmr18068685eec.1.1798323913863;
        Sat, 26 Dec 2026 14:25:13 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm42631994eec.1.2026.12.26.14.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:25:13 -0800 (PST)
Date: Sat, 26 Dec 2026 14:25:12 -0800
Message-ID: <aae33d9b86ed44c6147cc178167e2459@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org,
	mpearson-lenovo@squebb.ca,
	derekjohn.clark@gmail.com,
	i@rong.moe,
	linux-input@vger.kernel.org,
	ilpo.jarvinen@linux.intel.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 0/3] platform/x86: Yoga Book headset detection and haptics
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Maurizio,

On Fri, Dec 25, 2026 at 12:29:32AM +0100, Maurizio Casciano wrote:
> The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
> and actuator properties for two DRV2604 devices enumerated by ACPI.
> The companion ASoC series uses the headset detector.

On patch 1, adding optional_gpio_irq with implicit IRQ-trigger side
effects to work around x86-android-tablets not supporting -EPROBE_DEFER
looks like the wrong layer. x86-android-tablets already relies on
dev_info->modules to preload required providers, and if real probe
deferral is needed it should be converted away from
platform_create_bundle() and __init annotations instead of adding
per-client opt-out flags.

On patch 3, I agree with Rong that adding a new built-in arch_initcall
driver with an I2C bus notifier and an XArray just for one Yoga Book
model is too much. Unless the DRV2604 ACPI nodes define _PS0/_PS3
methods or power resources needed to power the chips, we can suppress
their ACPI enumeration on YB1-X91 in drivers/acpi/x86/utils.c and
instantiate both clients declaratively in x86-android-tablets/lenovo.c
using the Cherryview GPIO software nodes. Otherwise, attaching the
properties from x86-android-tablets/lenovo.c or lenovo/yogabook.c and
calling device_reprobe() would still keep this modular without a new
built-in driver.

Please wait for Hans or Ilpo to weigh in on where they want this to
live before sending another revision.

Thanks.

-- 
Dmitry
