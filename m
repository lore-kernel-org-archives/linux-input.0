Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.44.14.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759601;
	b=eJ0Rh6jL2aRetJ0ebbtFbz1OlWdiGAAf34ML08bq5Cez8dS1zZsHsmuCKeBxcIJPP15d
	 SceaES5W0yLbllYP5V8M5oBcwgAMmI1hy3QxvhHd29gUe5r9TB7ozU3yQMfjbVc7TPN7Z
	 k6gZa0JFPaSzPd5w/MemIXM5+wz3G+Y6jYHMswKNNhTR2woUtF4b/5226V50OhfXdpTa8
	 L5gn5HQKq72wIWF6tFznPHX9epoxhi/ql35E55LGBVSV97ZrB8EG56pdfqNYO0oToS+zE
	 JZGixV2yOCHT7UX5TuTa31LrUMvedTP+w4b5otq51iv2wpcz1YcvWHZQeN4crUzLXJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759601;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ag+RYDpHkIhZ0cilp/xvQOUxBwXudS7opHk10e2Ky0o=;
	b=KmU8Nr9fAfi7qs/sPr7oT4AxvylYMyhCy7RVYCE+V+L3SJg5GIOfMoxaDiAWPT/O/57y
	 8EBfr0o9qs4t9uFwFYeCsMi96lK5qtn0m1PC8Q7d+n178uqxBxJGudvqzH3VGUzpb8kD/
	 2XttzCdakhKq22TtKfERfLA6lXhkc475qggTxiTtCGC6gJUWfczWhrcPU+rgMjOVcWfQt
	 hDRYgf8KxVauQF5pe/IODlKDXPacO5r84LcWrfK0fLbieIcvefn3OWPt7jIstNzo/0a+1
	 JzD7jRcGPiGzbsK344rdGQaHnDeOLBRDlSGCVN1vcTcp1lkP0nwmuLegFipjWQv5qtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=aUkKb5wP;
	arc=none smtp.remote-ip=31.44.14.16
Received: from forward500d.mail.yandex.net (forward500d.mail.yandex.net [31.44.14.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB280606A31A
	for <linux-input@vger.kernel.org>; Sun, 20 Dec 2026 09:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB280606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=aUkKb5wP
Received: from mail-nwsmtp-smtp-production-canary-68 (unknown)
	by forward500d.mail.yandex.net (postfix) with ESMTPS id 2141A80629;
	Sun, 20 Dec 2026 12:39:50 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-canary-68 with ESMTPSA id YdZitHdkAGk0-CLkMG3e6;
	Sun, 20 Dec 2026 12:39:49 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797759589; bh=Ag+RYDpHkIhZ0cilp/xvQOUxBwXudS7opHk10e2Ky0o=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=aUkKb5wPVRHcyHt+LRmJnxTafqEWtMW0W73D5TvF/dWFHwHHV/cBYO943F0o0sZsN
	 yqIqM9AADP0iyaVfmQNxt32tYNdYRv2kV4E+v2z/KctLXI4TkpZ0DxCBCXhG8aUH7x
	 CpYFIN1bmRZI4hmxF0no/bvil/0R4P5pEwfXYL8M=
Authentication-Results: mail-nwsmtp-smtp-production-canary-68; dkim=pass header.i=@yandex.ru
From: Rostislav Maksimenko <Maildeltachat1@yandex.ru>
To: dmitry.torokhov@gmail.com
Cc: linux-input@vger.kernel.org
Subject: Re: [PATCH] Input: i8042 - add reset quirk for NEC VersaPro PC-VK22TGSCN
Date: Sun, 20 Dec 2026 12:39:24 +0300
Message-ID: <20261220093924.12208-1-Maildeltachat1@yandex.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113237.3150-1-Maildeltachat1@yandex.ru>
References: <20261201113237.3150-1-Maildeltachat1@yandex.ru>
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

Hi Dmitry,

Gentle ping on this one. The data you asked for was posted in this thread on
Dec 1: the rebind test on a failing boot (both the keyboard and the touchpad
come back, so it looks like a timing race rather than a permanently wedged
controller), the i8042.debug=1 traces from a failing and from a working
i8042.reset boot, and the cold-boot statistics.

In short: the AUX probe reads a stale power-on scan code (0x69) from the
not-yet-ready EC, i8042_check_aux() gives up after a single attempt, and the
keyboard recovers on its own about 0.8 s later. So the quirk does fix it, but
the evidence points at delay/retry rather than a hard need for the 0xaa
selftest.

If you would prefer a different fix shape (for example retrying the AUX probe
instead of adding a DMI reset quirk), say the word and I will test it and send
a v2. If it is just a matter of timing around the merge window, no rush.

Thanks,
