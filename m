Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359387;
	b=Re1tZn5SCZ2yIa20jCIduDQeQi+6r1joLpbsZx4YnLSwGGIoJKnv9C3En3Bvod/puN1r
	 J8lrX2vxgb0ys6e41QkGMKE42vEtSz6u/ZN6EAgP7JERZCzW8q03EnfyNbXIouue5NGVn
	 b/2hEoBbbBBpFC3QyxR++gmAGPUHhMJShOPZNche3qAdoTMvIwgFWMe1v0m5E7yhU+t/H
	 BWk0gU1ZQaWFzb6V0DIQrUobrpY8bVh3R80kyXCZLoqrsmpkAvhKsFMcHQuGP+Z9CfWAx
	 LZKQzqhw7Hm9y9aOyzQy3gzjaF6RBBQmmBRkoSt+dDYTL69zBtOtAFJXk5g3Bx/9Cvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0bl0ynDLbNq9kTnNzDNh+/GBdvokPIvAWL5ZXTqg1JU=;
	b=QfCfouSG4y/BnqQsAtq18S56urNcYpEKdqzecByTYwTwMERgkp8CNVedBn82nx4G9rxK
	 vs3RVh2j+rgq9HGZigonlalpXodslISlhtBqFY9janbQKYAWG9spkfyNmlWnx9zpMvwrb
	 ThaMLGjWKjN7UKXXWmF1cBkaO6orNLmVhWewjiY3KM94BX5TSDBW4NmBiZ81xDrKN9x10
	 gWr8njeh+e79jm5AmkvSpj2rGInyrIIcf1Rrh+b0dllXfWxjQDtulvj8ZP6LECcTtgDAS
	 9Uwzqb9wuNBIUiWXAV6YTyHY7UdEwPvXoYk6ALQnciYl7es6SgL60tUrN9pMV+eLJVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFlT9aGC;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790B2606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 18:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dFlT9aGC
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a18d15c4cso1645547eec.1
        for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 10:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359386; x=1797964186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bl0ynDLbNq9kTnNzDNh+/GBdvokPIvAWL5ZXTqg1JU=;
        b=dFlT9aGC2SbJ2hAAeJNU9vv2bxzEWkRcAbq8zqaRPf7Yoe3L21WlVfTcbGpmDo1TbH
         2/Gw4KgL6QBsjQdS9eaHPYY4rHOmpDmqHfmcW7kQEyeDQ+OCA713gvWN/0AJFO4PhFQA
         Jf4KDBUvpm5VgHwAh8f5GiaXT6vlRP38nBT3hD+qMGtPpvtL4Ya33h2ijeqt2x0Mheg8
         MQoCiKOD8AOycrcZZcPHSSRFsSY7Jmt3J47mJqxcCFVVovc/rPziGiAJw0undnA+E7YW
         wGi6tYuvPZIzqNE6cVqqdyXz3KZf48u8wLtnn9hlz569pmRx+QkWFDQIIHarICuPijVl
         +Tyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359386; x=1797964186;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0bl0ynDLbNq9kTnNzDNh+/GBdvokPIvAWL5ZXTqg1JU=;
        b=I4bdv/bPQeGt+MFhJqIrijCFl3m2O5zT81oxf1iKCOqhflJF2JJUmcIAjOl2JX/bm5
         iKyj0lxGJD3J1crglnrZHIkRe2Fa3ZUuAmYqkormyyr3lSVj9V0nK7nyTr328jBGNStF
         g2c5jtwUADsiZfDUhSC3pFTx7YPLCl7sDaoBAp4Mh9zgrs7WsBRRXuFhEtDksJFhJQgT
         CCWI8Yqf5laOwvoefxme+dxnd9bz8EjNUM4dEMlFJcdW9O8QQeRQfbgdiFtGOx/OUdLs
         0ZFmbeGSfwRvkLpt/sEuW5QK5pFrpfBtr4EaPCPSUVDMqIOFnI4cZ4FPNIiqVySxTsTk
         dkTQ==
X-Gm-Message-State: AB4q+uFpkq3ZXRzofBFtGlQrICbjWqvgtn6mzm6T4QhpBtGcC/kDpd4e
	OxuKnS6ry/pLGfTtpP7JQ5bfFrb0sbqlDOib/sXyvHac1fE1zNtw7xGp
X-Gm-Gg: AZFdTZeDVj11uOthQxqD5PT4zrsv4SvL3IdkZULX6Iqj/xR7OfPwxqs1N4G3wLEQLtw
	ujo7t3pFfG3T2S+E0mc0rXhKsst4g9urXRZHL8ct89UFlbvcGUaqeQRt9lIInPTedgYytJn++qJ
	RRY+WnJqDvHW/0zWUiV4xl9Kexp3ShJJDZHEmsId8ymV4TAW8UOZoiaUiXVm/GO0CpI41PM5g68
	q8L8hxsSbFiL6rPS9M8P14D/dxHypd8vJmxpxf+tiBRMlm2opOlvSVUe271pCYZ/514f1iuTU5l
	KkchxIdOTqrRoGQGkrNZyWgDmrwQZm9IUvJzCfcIykQiO+dWW7OGauYx52b9GLSnP//4vmHjklb
	pzmirX7+6NVaBF9YK/PiAPvvIgYxO3iJU54j8sT5wSl/Yua+L/UhPmulKy2KwOtVn/VmuZOkkPr
	GlTCchHi8IL+yyEyCFJwsHcahVN6e6W1hfKRUt19CL5qF055iCc+nCAdNAhj0KbBOJ0exOEZQP4
	N9VBc35EyCA4QPvrQI0CVsO+Vb4Pi+Y7SQ6KjU1wgYMXMnEx58zQpC9oDPMVm/ZDqhP5t0QsQMH
	rjuaXr5G4sAF5d1/i77hFERbq2xuHld9E23HyjuEbLc0lZtuBbDyQMLRXgOdhaciZocJqYDOwIz
	c6S8C+t8Y5ABamkHwEnmbf9gEap6PMA==
X-Received: by 2002:a05:7300:4350:b0:387:465a:8e77 with SMTP id 5a478bee46e88-38a542d72b3mr205536eec.16.1797359386343;
        Tue, 15 Dec 2026 10:29:46 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm6497651eec.27.2026.12.15.10.29.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:46 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: kenhou@kenhou.net
Cc: linux-input@vger.kernel.org,
	Jiri Kosina <jikos@kernel.org>,
	Ana Veto <green.koala2979@fastmail.com>,
	Denis Benato <denis.benato@linux.dev>
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Tue, 15 Dec 2026 10:29:40 -0800
Message-ID: <20261215182941.774873-1-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211082859.97967-1-kenhou@kenhou.net>
References: 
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

Hi Kenhou,

I just posted v4 of my suspend, resume and ROM commit series:
https://lore.kernel.org/linux-input/20261215181251.742256-1-derekjohn.clark@gmail.com/

Could you rebase your ACK guard on top of it and send it as v7? Two
hunks move once my series lands:

1) __claw_hw_output_report: my drain patch converted the bare
   suspended reads to READ_ONCE, so your "if (drvdata->suspended)"
   context line is now "if (READ_ONCE(drvdata->suspended))". Your
   timeout-0 abort check lands in the same place.

2) claw_rgb_queue_fn: my defer patch reworked the tail of the worker.
   The "if (ret && ret != -EBUSY)" dev_err line is gone; -EBUSY now
   takes an early return with a re-arm, other errors go through a
   bounded retry budget, and a success path clears the counter. Your
   -ENODEV and removing check belongs right after the
   claw_apply_rgb_state() call, before the -EBUSY branch, so unbind
   stops the worker before it re-arms.

I'm asking Ana to rebase on top of v7 to complete the series, so
please Cc her when you send.

Thanks,
Derek
