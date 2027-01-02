Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891976;
	b=sACyS9Xfa9vK8edjUVajheQSjLn2lZmt/W9v/LCbdNnCZMyYPfQZmvOuKDMi9XIFN2mQ
	 y++qByNNUuFeX0eXzdxAczbkqT7VZjEQrgTswisO0/o3sRgv8Y8T53alMMpKotYb0C/Wt
	 TLnhKgGZaFL/+VTgCMqPBCa18B39yje4TfzxjD7N9aqO+mDDSgEIZAe4a8tGG9ruP8p3h
	 rRoFkUD+WdTWUoskv9iruFfnsuX0yHTmKP+0WXudQEbBKVYOZuQ6NlN7h68t38zsWE+BZ
	 0EVpCwpWE0amG0pKcY/qfSzZTdorStV+KLRkComi12nylxMOBSl/oMvuTy9M6+DJ9XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891976;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y3QfHPsAteLF0jWd00ljq9mqF9xlNkw0m//mvCE09f8=;
	b=FFc/YGfoBBikTbM6EVbehv6ajFJgp6clO9SSw7SM8c6r1vielhOc/FPtZghE3yyovxcb
	 ls0ildtVbfHKal39Qhml79xU3YYI1AZEz+5aMpR8leIFbUEiTXI7zu5cy482Wb3pyy9k2
	 +lgO4YDCvPg9ap3RifUI3rR3ucwoWqVFChy5C8Xm5Pq15/+3YBau2QTHDXTzcCLquArO/
	 GO+DahhWgl0nJM9qmG3Lu+YQYlNQG4SXNkUjj0uItTgbMdYAMzVJ6n8vlSt/CmUJ0TRH7
	 dLRa5o41+KUz/m+uVKVvNQkY7j+W9rh8u1jScTlGmSw+c3HD3iZzGOyqb28ElqD63bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nura.eco;
	spf=pass smtp.mailfrom=nura.eco;
	dkim=pass header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=T61oSZxw;
	arc=none smtp.remote-ip=95.215.58.97
Received: from out-97.mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D201606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 12:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D201606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nura.eco
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nura.eco
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nura.eco header.i=@nura.eco header.a=rsa-sha256 header.s=key1 header.b=T61oSZxw
X-Envelope-To: linux-input@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BKcER3J+8pftDFOz84dkujSqwlfBOgTHa6jqaf31jkg=;
 c=simple/simple; d=nura.eco;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798891972; v=1; x=1799496772;
 b=T61oSZxwqShEqn+ZeYP3DiH+BnwUGWVcoDHUAs6cGta/W5wdX9Lw3r9jdA3Y5qdoxPLB9kVk
 gcyvfrxNTeOWvS30Z4bowmbFTXqEqvYDrPHLmX0MFLWrK02ekWBJzU2jCT5wA0qv7Ih9ZNWN5C0
 +q2CR2ojq3vUFDT/sQw7cYuNqidkwsbVw52+RWawdkZswSBM+qz5S8AiHtaodS1EXoZttB/RI2D
 d0qtSriUmVXZNFyU/jxEGBktYovuijtVbmkgn8V2MRDDnEsUa1FkdDCO8S6a6ufVCsv9wFgefnf
 lIE/1xWbzVjoYe2XelbteTGmGf3NkOeu6C2Ow3Tsq3HDQ==
X-Envelope-To: linux-input@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3453ad33d779fa15;
	Sat, 02 Jan 2027 12:12:52 +0000
X-Mizu-Trace-ID: 3453ad33d779fa15
X-Migadu-Flow: FLOW_OUT
From: Anton Bambura <jenneron@nura.eco>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	~postmarketos/upstreaming@lists.sr.ht,
	Vivek Desai <aqemail@gmail.com>
Subject: [PATCH v2 0/2] input: adc-joystick: support IIO_CHAN_INFO_PROCESSED
Date: Sat,  2 Jan 2027 14:12:03 +0200
Message-ID: <20270102121205.101216-1-jenneron@nura.eco>
X-Mailer: git-send-email 2.56.1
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

Adds support for IIO_CHAN_INFO_PROCESSED in adc-joystick, tested on
AYN Odin handheld with qcom-spmi-adc5.

---
Changes in v2:
- new inkern helper that checks whether a channel advertises an
attribute
- moved the logic to probe function
- CC new people because of inkern.c changes

Anton Bambura (2):
  iio: inkern: add iio_channel_has_attribute
  input: adc-joystick: support IIO_CHAN_INFO_PROCESSED

 drivers/iio/inkern.c                  | 13 +++++++++++++
 drivers/input/joystick/adc-joystick.c | 17 +++++++++++++++--
 include/linux/iio/consumer.h          | 10 ++++++++++
 3 files changed, 38 insertions(+), 2 deletions(-)

-- 
2.56.1

