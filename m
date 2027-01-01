Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762682;
	b=JwfFpCmY11n6sdXMdr91BOW+ZPcVQ0K2iL9ZTROcvz/9xWS3LYDcbyuFq6nmFjZY7zQY
	 UbX9OgmuW835pON/l6c8C/wNcA1PCRgw67VfA8Ehid9O8GCAkVWFqtnrWVcvuDSUMmIit
	 cN+EfzM4lUPCXobrlyKkr3aDyWOt6LFUVlBy3W4d0Xx9BI5MClJfhNm34Pzxf6LOqVhq/
	 Q9kYqqBDsYXDjN26ZrpgKrSONrRykQWpwGakHTy4ZNhW0ARSyreuD2IBhwQjR5EGBTdPY
	 L/IBETUB14Kd8IseJv3axeQ5kZr4HbUUoeFwyOqde6y4YgOSYn5/x0QOzK5vl9YhGhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762682;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Wudlp2fL2N9E60gWf8NQZvRX/dnMFC5t9v6v04/bCjc=;
	b=TjepDvByh1q7blX2W9DqxBKXnHgOvDFyxoTIgBWxsH1aVZofXB+Pn/5dd5ePhO1FYNJF
	 V2UcEgDFu7IPZ7nyBvTsM681Q+HMhzZdBVZzREOUH8p4dJRgCuURSxoU0pejCMRnoIV8W
	 T3T1nOk5F7KSb9asjc+qVsVZ2UJf0luFtC7e7q6WKVhzTqH6NQAao63FmWEufWT31q9Ps
	 DlDYIX7FXg2P4CCaM4OuRPrcGSxmbpaTrOreX45kUgQq9zwyxfMULmRwfueJw9uUQ/Taj
	 rWCi1M5xDR7dQizKtlkAr1zVUwwcComHe34v7pI6Tb2o1uQkff++6ZmQelE9WIOqRQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6Il4hTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459A0606A686;
	Fri,  1 Jan 2027 00:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6Il4hTO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798762681;
	b=ZY0OnuHMOjb+4m7nRWRQXRR0GbLeN+ffpKOcA0dkO8bkDJuYXpAgzXMSE7kO+DTrOzXt
	 2uqOnQeZQUHoSA14nVyfeSUYgDP5P1ehF2Tsfv0RN3+4oqff/1XZhX03pH1TnISkNbpXT
	 BASCF2HU++0C4ZShMSrgID1qRYz+fAqgJJlTC28A9irXC2eBi6ot25Fm/aoBcMX0AGIly
	 b0D8pMXRodWaHjEZDkr8nyczNndR3Mo0l6AKsp1UNlkLlOv9JwNrNOrs2EFTRPlNCHKRp
	 oIQwnDq1bS4/tnFJtXQme9oeI5dwo87ImTBquW9LaYGwfJ2rbAQ7BmuJiV8peU/6cJg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798762681;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Wudlp2fL2N9E60gWf8NQZvRX/dnMFC5t9v6v04/bCjc=;
	b=Wx76Myle1sBDtTmBk77v6YhoNgvkgsbX9vPBqG/Uvm4WXfiHPF5fvNlke5bnjDcyZryF
	 0unCdop+B4l7SMKL7XM1iHbhI9B0+suYgGjZVzWg1YMYyiQ5GIDOwFhvgYzA9foS3qJNO
	 X6pbmFWUplPCLYQf9ymT+Q9IxdTZABR8tJiJGSUd84pFi0ypvrZpuDjcV/3+b31dNIdA1
	 6QtPyLsso79zoUW5y0Uy6OIfCyCVDwJ6fIT+Vbqn/Jtay4v3VtDy+mnN+lqXVnya5HrQi
	 yYAJ+bgyDzc0WC98Zp66II37dTvHy2J2q/YGSTZ1dzzVWidB/nlBxJRfSAQ7sI2ZXtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 64A361F000CA;
	Fri,  1 Jan 2027 00:18:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762681;
	bh=Wudlp2fL2N9E60gWf8NQZvRX/dnMFC5t9v6v04/bCjc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=n6Il4hTOOU0mPosfXeRUqLZ2i4q98WWI7pvN3GrJeuOThwnkQL/fkiUkum2n8U55q
	 1+j9kvsFEKTB5YLnhDZh7fm6g9+QfOIvNGhIicEcm3ZVmWgcNwhWe5itXVBlCOCS1B
	 CByz0b9rbfCEE0m31Bz6ttirOrk/FKcmAqvx2evCNSUz5HdaGmhy2U1PTCllV6uAgY
	 HEhYZx/VBU88V/4/iWpQwiFo5PSL8Ea/ZIp0v9bC3uXNVwthRw9G/U2uIV5Bqc/KG4
	 YUZOT+DfsJfiSo9ReccWWgzGEsfKAbpBE8LyWh3i7jgen80Y7JWiNKakjpOaiTSMM8
	 Dxk8k1pOjMz7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE19C54F52;
	Fri,  1 Jan 2027 00:18:00 +0000 (UTC)
From: Mikhail Nezhinsky via B4 Relay <devnull+mikhail.nezhinsky.gmail.com@kernel.org>
Subject: [PATCH 0/2] Fix an interpolation overflow and the ncpXXwm474 table
Date: Fri, 01 Jan 2027 01:17:59 +0100
Message-Id: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3bySZN3yXBNzE11LMzMLUyMLo1TTREMloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loAjsCkgm0AAAA=
X-Change-ID: 20261230-ntc-wm474-96685282e5a1
To: Guenter Roeck <linux@roeck-us.net>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, 
 Emil Dahl Juhl <juhl.emildahl@gmail.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, linux-hwmon@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-input@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762680; l=1064;
 i=mikhail.nezhinsky@gmail.com; s=20261230; h=from:subject:message-id;
 bh=ZYsKhZLmRC6TrVH876qlAfm6dJF2MV3cc4Y+GjusVso=;
 b=y96amNHEiyR8eZOWhEKuoyg/kOFgpVga2riUklEGF9Mb0utHxWnfGVcq/Vzc8W5K6ZYReCUWq
 rdh9HRpJZaUCXyJ5ZiFLFPpUi76TC/yS8fS8CL3y61TQXYXLqCXLAK6
X-Developer-Key: i=mikhail.nezhinsky@gmail.com; a=ed25519;
 pk=GPXxywd0/I6QsnzylsA6w4lYLXfW18h5IFahcmpO55w=
X-Endpoint-Received: by B4 Relay for mikhail.nezhinsky@gmail.com/20261230
 with auth_id=2051
X-Original-From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
Reply-To: mikhail.nezhinsky@gmail.com

fixp_linear_interpolate() overflows with tables of ntc_thermistor and of
the Samsung batteries. Patch 1 fixes the helper. Patch 2 corrects the
NCP18WM474 table, whose new values need patch 1.

The series crosses trees: fixp-arith.h has no MAINTAINERS entry of its
own, and its last changes went through Dmitry Torokhov. Guenter, could
you take both through hwmon, if Dmitry and Sebastian agree? Otherwise
patch 1 has to go in first.

AI agents found the problems and prepared the patches and this text.
Compile-tested only, not run on hardware.

---
Mikhail Nezhinsky (2):
      fixp-arith: Fix overflow in fixp_linear_interpolate()
      hwmon: (ntc_thermistor) Fix the ncpXXwm474 sensor table

 drivers/hwmon/ntc_thermistor.c | 66 +++++++++++++++++++++---------------------
 include/linux/fixp-arith.h     |  3 +-
 2 files changed, 35 insertions(+), 34 deletions(-)
---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20261230-ntc-wm474-96685282e5a1

Best regards,
--  
Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>


