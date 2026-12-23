Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046661;
	b=WoiYNfMS+QSewUglDqGj9TW2EG3O+AE75K9Bed2QUFZPqwNvnmWguygdbX0CEKAjkqKn
	 Wnj6PUKJUs5lK0t3jL8rQGoSQ94Fno2vSMcWNmfi3BlK5FUPeqr4L6Cyjv6XCXUUnlJjk
	 wnMlwjAcA4TJxUdQiOxTuzCwt5jMJkx7PiDWqg4YCNBTAdEh7V+T8FUj9cVFF1raWvXcy
	 JHFAYwP8ejirrJqi6OySBg7B6vF0uCcHys2/+wpL7Gy9qD4Qf62DHYN89Hucueaux/c56
	 7M0aRwSHMVb5N/AzPoDlVdLsH7wPxzH4emA8/VjIm0KKrM/Qx9PTFuaLw8/z3lY73gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
	b=5MYBRpi5PMyCeZ0UaLE5sirV6LfahWkfwWlEHbmy998fh3gw9AdvWpOlvPOt5aJb6960
	 fa3+V0cOu0iXV41u+AXnTz2iUw7aEBD4m+JVOG06ROlFzvJq1X5oODWvJgjv838MV5m5i
	 OzdZ+Ik8S9cLAsunWu5hgaWbB495/ygUfoxQCXiQK1/gridvixtcBR4jLCj6K2CuQZoLz
	 dKN+0Pz0Dfh8vpH4nmHfOIfEvTKlMsyDs2rcipSo2vQ/AFptM/3Xd1Cm2aMGTXkLhwQTU
	 wx9GHSviLI+XmObfArLOAHQUgPnjgNkd3sru6tzo9coKo/E/XNjVozP7eIeZYZcdlXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=p8ZIwtoB;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C171A606A333
	for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 17:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C171A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=p8ZIwtoB
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso15519455e9.3
        for <linux-input@vger.kernel.org>; Wed, 23 Dec 2026 09:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046659; x=1798651459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
        b=p8ZIwtoB/LN7tt5ztoY+pJMA28VulmqalkMCz1PWnWXBlwBPjj/COL9wk6ge7Ydc/6
         X1ZlIuCfXkkFCES3wJNdXBd1E2ty5Kr2QdQkLfqmROH43Rs/SPxKr4wqS5tZz8rjQ/dN
         4eB0HX6oYQTa/+Vp4/bPetwuFRQl+5VkOGUH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046659; x=1798651459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
        b=2hRCyp4VqqYMauqHOwG1UkmgQYmbeyVsUxXCkWOGzYP1bc7CsoGN9KmKgDpHix6Hp3
         kiHKrWXucveC9deddN9qFro0XqX5FvEzgt4ii+1oTyf1TF1kOHw+TOSCwYWPTCL7m1uU
         UtPqvHN1z4BysTLEi+Qj77g8WhDo+4wRNeadgNJ878sUjfOYTj6J1P96GYROZ+ECoMjk
         TZekgoHBg/zBQxqQJ7tv+1VEPaN/UG+9OeB6ox4NlUxMrU0CrEHrn257SiLlB8ExTaZY
         BX959m22r3Eg6apOLprszkK+BHUy8sOalUnbItOBn3voreAaUtn57/0qVPf/N6AWoqya
         Us5g==
X-Forwarded-Encrypted: i=1; AL+hErHoX2fXlUtpqti4yTLbqO8BTX6BPAjkOlDd5mSNDTxhq2la2mde1Zkcq8sUK0SJ5cHsslL8sFttLTtrQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvsjBZt9uPH99HWBL7aS6HcqD089xD+eWDLzKE/K0MOSytOLiP
	3FZE7x5OUjrqiYqYkT4AuzVargc5HBHdK4K6/hRKd0kjTYxlhNofelzC+57B9brjfNU=
X-Gm-Gg: AZFdTZc02ksDLeNBoQ8uVyKMjpOND0HSCMID16EREVrxSG4verqV8a+kliLGh6rZtuU
	xfPb0drjMkZSZ6PeFmeCqpJTaIhaYvzdR+rPZFf4CWiV7ofueb8dgq2f/U53/v5onf9q5g8R49b
	i6Y9WLpnRN0qnapPp6ZyMbCQNVecFaapMzwJbnuFX9LQxEfDAjkEkxxP0yJ35n+jAB5HlBb8A8Y
	Xi2crSSYrnJ4aTi225aDtBDiTxjPfRTjhHNv7VaCJ/fG4gB/nBrWdN3T3JZTJai32+uDpugPAOV
	6PFWclVdF2vRdlYvIGiO27sUEDMulvMFPj2SuwxIUmdRJC86KNkB/353kTrMzbrrRh8/d5uAX1L
	rsh81DfQgfVkk1QyEV5q9VL23GuwkxD0JoR2/O9OlJU4KGSXJWAlEDyp6P8m3WCOqh1bSyJacMT
	yUlcWum+9Xnos0VHvU9Aygf9JBneT/f9O1riUEuWK4pqNbqhRGNgHzLYjGBNx9ZhWxo/rBrDhiv
	/IRCbYtYozCT5UcHkWl8iTLAOTHXcVed+b+fO8/P8NY7PDSnQ5u6PTi7otoAE7oU/V+kv4MJCki
	nmyBhCku0oNtRQ4XSizaUqvlyOCfe7bCOtGpAHDLkicwU7o+CCfQfH4W4P0Lds9MtKtwI6qu2vE
	UWla7fB2AIoFuTDMGQh59yCjZt9WYO9z5E3rwRtVYxBjRhkR35m1weeHHOJou58tY/RRF7sNfcx
	iBzx48W0rGVUcfjj/i76KnzMpTmTHvPWRs5CGOhBv/r7gYtvJUGg==
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr127006355e9.19.1798046659210;
        Wed, 23 Dec 2026 09:24:19 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:18 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Hamamdjian <azkali.limited@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	=?UTF-8?q?Kamil=20Go=C5=82da?= <kamil.golda@protonmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Simon Budig <simon.budig@kernelconcepts.de>,
	Yedaya Katsman <yedaya.ka@gmail.com>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org
Subject: [PATCH 0/3] Input: edt-ft5x06 - fix report_rate sysfs handling
Date: Wed, 23 Dec 2026 18:23:57 +0100
Message-ID: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The report_rate sysfs attribute is exposed on controllers without a
report rate register and accepts out-of-range values on M06 and M12.

This series hides the attribute where it is not supported, restores
the range checks and documents the units used on each controller.

The value exposed through sysfs is still the raw register value, so
the ABI is unchanged.

Tested on i.MX6ULL and i.MX28 boards with the following controllers:
- M06: values outside the 3-14 range are rejected
- M12: attribute still available
- M09 and generic FocalTech: attribute hidden


Dario Binacchi (3):
  Input: edt-ft5x06 - hide report_rate when not supported
  Input: edt-ft5x06 - restore report_rate range checks
  Input: edt-ft5x06 - document report_rate units

 Documentation/input/devices/edt-ft5x06.rst |  6 ++++-
 drivers/input/touchscreen/edt-ft5x06.c     | 27 ++++++++++++++++++++--
 2 files changed, 30 insertions(+), 3 deletions(-)

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
branch: edt-ft5x06-report-rate

-- 
2.43.0

