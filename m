Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417923;
	b=C1qqiCxk6B5sjw8HITkjoyUJE3hJ2/NLDbqODHiz/fYIXvexKwVQXNkcSvJYXEDgvgch
	 dIng1bsyWk5T6b2cEyW5Ut884gzKlpRgLgew92D2RTDicJLeyFNxRgYoZ4W+pG1GRIq5h
	 qp3gYDYISFV7vMsYw/MH6frikbI1tsJo6NuKzQ59JAlNSLOmMRkrkl3COemF6pWPlyMZU
	 kyqVq6jADtLYoDt/Jprzt8Jdt5B/sLopOI414xDaDfIeKnwIUq87IhOYu4y59lxhsgF87
	 c+wCseAF9HgVjfjqpr4lyIgrZDNjh6pTffvmq+KLlIbwPy2zVjM1mZhIAJwCUZw8bhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=44Luxs+nSYnaLLgE3+UH0P2De0d4rqUNLml/Leu2Y2o=;
	b=gSAILLPs3EpyYsAAhMQDcwRPi4Z8lF37hQSPVd6t55o+yrRRPA9Ly90cwWGiiEXw9fwH
	 Kt+FUS46OB/U+/50DSbj12RJuauFwk36/Ab/8feRPyqj4gxSbICxoY083y6ew4ue/fbr2
	 iqVng1gMtF7ofkfOz5jUS24dFWzdSMpj7XoC7eI1KZUoItOGGNjr0+gkCpeuZTTj5Git2
	 qs81iNPYitkkHgWhxHr3zHuKQl4VhnjSG7SGonsJiHyK7PJeBofuoqsUIs9Jv0yIgiZsf
	 wkt2Z1BWT+w6JnxkTYI4YZ7OXPPi4wwrMrEyRkJGpbjbfGlFpNQQt2w2mqOK7vF11oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X00C2wni;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59154606A33E
	for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 10:45:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59154606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=X00C2wni
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3873d290514so263915eec.1
        for <linux-input@vger.kernel.org>; Wed, 16 Dec 2026 02:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1797417922; x=1798022722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=44Luxs+nSYnaLLgE3+UH0P2De0d4rqUNLml/Leu2Y2o=;
        b=X00C2wniYhu7LH5+JhE4xVVgBmngv9U+mrZ+FAQ0eM4djZHtMuHiwE0aT5SM7QWahA
         bJamMO0LVLfJ1Zt68onn14LMPNl5N1O9gjLb1xR81Rhv7TG4L5twoi0z2c+z3waInNCq
         j0Vq8FFnVkbz9CdrCDRZstJfsFBDHuPWQozBDv5sKGmRAhySykLy4gQu3R/K9+T6RCmm
         nGM+upiu1c93VJPNBNMs69WzLCKM5S6aZo15yaSfBnmezyQ4xgQGvZ7JT3FDotZiWnNc
         74viqoiQ1BUVB8stu32AknUDnsWbIY87mX2mV4s2THszgWy8xBICKQYzoQx1mX0MNUbk
         oHFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417922; x=1798022722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44Luxs+nSYnaLLgE3+UH0P2De0d4rqUNLml/Leu2Y2o=;
        b=gQPTPxszPJ5YICO/5LX0u+FTpKSKVzmmvmcMaR9QvV6HNsf7Zrh/SXumuojJ+SkHNl
         wfZ235WC/Qyb3yVRvIDAdWKx5v3t9qZ9oD9EoQe173ZVg6+5ugaAHPA3kugyXZtQjF+b
         owYQ+oqGhMqIJhZzmjTVtXubfVOYWqZ4n0S/PwoFojlXv1ItcY+OAW3hdARkr8DmdhrM
         vz0Km+FGBFdtMIlC0z5alRINqBZZvqE59v3e0qme2fByrg2/KivjCeGXNdYCxKQ8Zk2G
         vk1P1tN98TK46uRsbTCbycO/WHXwHuj5KkoFInZYiRosEHf/TaF9rVtL8xPDFonA7fVO
         cHSA==
X-Forwarded-Encrypted: i=1; AL+hErGrjEuPOyzAk2mia/bXYQnC/HMhuzXKmkuJM6PXqlAjcq2fJk7n98uiJJ8SZ87kVchDjFACX5VINKqOYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJXQbIyMluW06pHycSeeWmmRTJiQhfSmNGO+TUeVRYGUpHSAbB
	pd3q5uLDITVxrM+exRZrysIWenEuBbBWwAEbDKFW5/OGBci1wkFWmlqgayqtTYYmQl9LC7pbZGl
	A9W9MvKlI6g==
X-Gm-Gg: AZFdTZcI7BR3sC+RdQU9RszZ4xvQJm4C1S+0skYq1ZIGFxr0mmiGHkLwJnO01ie/s+J
	QRrbz60tLxXG+7+s6n1ejLXbTSO3gJbquDCwxJUL5NanBL+hsalDokKuK89B8SqiMOY21iRXQ4t
	JL6jDd1L29MT3GO34Ey745jfpqZlBOSGEh2aUw8qbcgn3X2+qeE4vZq5ei3nGYGQ4bLMOmdtX9S
	HokE2gfKtLnMaJLCXUPr8fjHqIvKqG+Rl2orucAqOGBsiP8EZi79FlREJwRkPOx7O+Wlu7Jmoj6
	Mm3rQMJMyT5jJB2DFcczxzyGPPkHSGjsYmYEPRO4KIjzrQinLeZ+4rwil9sLDa+v7r6MB7sdgaJ
	D8VRejy+UhgI7gKGuCG06lUBcNlIJ1v3BNmLj6SdXs5Y/yu2F+Fh3e8yamgGiOoTYqXal3nxriF
	OvyqVeSnbdfiLF6LEdyf/soto58H2rsVP77saW5Zu25n/yR4KJvSIFqTE4tpHAQikFsV1Y6tlh8
	xAZ7gltbkyLE3k6qpxiZowDwcgwOM7/juackPNGHtnyRqK0mz+xqND/BmQvyjMaltyN73qgBo1f
	O7B3WWdkwqlCNI/m0iLKN1ho31Kwtch3m7awaVb7oKqNZr6ych3M2gMWpaGauU0QWSPGoTCEKF4
	5j1RHzL0u+XWzIfbmIArvOqpXt/y2leQI/qMulbNrOVoy6/TLtg==
X-Received: by 2002:a05:7301:7105:b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a542fdb61mr3030810eec.2.1797417922284;
        Wed, 16 Dec 2026 02:45:22 -0800 (PST)
Received: from z790m.tailf09bb7.ts.net ([2400:4051:e0c3:e700:2b7a:319b:62ac:ce07])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ca5a3sm10737282eec.4.2026.12.16.02.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:45:21 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>,
	Ana Veto <green.koala2979@fastmail.com>,
	Denis Benato <denis.benato@linux.dev>,
	linux-input@vger.kernel.org
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Wed, 16 Dec 2026 19:45:19 +0900
Message-ID: <20261216104519.1032985-1-kenhou@kenhou.net>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215182941.774873-1-derekjohn.clark@gmail.com>
References: <20261211082859.97967-1-kenhou@kenhou.net> <20261215182941.774873-1-derekjohn.clark@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Derek,

I have the v7 rebase ready on top of your v4 series with the two hunks
adjusted as you described.

Since the kernel test robot already flagged the unused update_kobjects
label in v4 5/9 (which breaks CONFIG_WERROR=y builds here as well), I
wanted to check before posting: are you planning to roll a v5 of your
series? If so, I'm happy to wait and rebase v7 onto v5 so Ana only has
to rebase once; otherwise I can send v7 on top of v4 right away.

Thanks,
Kenhou
