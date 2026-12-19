Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650723;
	b=rsjtXvpBea6dMh4fcEilc4SJMobHQbsmWYOe2UO4knzxjK+RAhP8za2iHtShVfqpBVYf
	 E9+AXXi0isFInr0IIT1Ca0nJFu9gtoultvUOmZUOdhXcg1ra6yZCN+V+Vnyo2TGLB7tzy
	 5egYxEpK1cfRTMSCp/1BJZfX8OgtT4kb1SyaI0bKPkulmqw/b/qkt95YzvKAPvffTcCPM
	 DlBSA7IbfT8/SoyQyqnZswRzyRbo8JsTMPot1BQX5ZfNlpO4mDjTMU00K2hDG7ylB03M9
	 FYISI1x2D1Sn2sbllCzm6xEnLUT1cECcO058T7RwFDvAcE9bFIEk8Zc2kKpeIyh8FcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650723;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=k9+xj297Y/n+jerZomWn6G6r2nbIkixk6NRIqflr3UA=;
	b=4vY75gc9Lar/8vkoH+hZnsOXRwmAny6p9V5GUTj0uWZ07gLZGVU4T1qVUIhhKN575dSF
	 okU3SWoY/h/xaQ/I5Xv9E4L4YEHHDipUGLQfdh+J4viIHsF1++8hUc5vDSuVBNtiFm7zG
	 Ef+wEf4iB1ABPp/BUSRfKnMmrAlC77AMuYwvUQ9qmrJRWMbOmwrLlvs+cRzTMS8kD+/tF
	 FXjvoZoGgrwHf2al4Ao3RbzQRDoyHWOKvh8SVvHUrU/HCM+Wj3RQ+HXNzIourbfBcIE7e
	 /lCvTWYngbyYVF2RdFdbD3LqVij+JAxpoH4Lz6Ia0bjZsg7GrCjoFydY7qbVK2X9Hdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Sw29TAdG;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A744606A32D;
	Sat, 19 Dec 2026 03:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A744606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Sw29TAdG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=k9+xj297Y/n+jerZomWn6G6r2nbIkixk6NRIqflr3UA=; b=Sw29TAdGYnGSazhD5qsMhEKboa
	0TXpUElG2RmE+AJs/RiX6k4KQrUPrPpA8ZqLSQcAOoZM0CCsRs71OPdyyo2uwhuZfKXc/nkroinoF
	QRoc0ZLQ2IDCniDPLT2oWgn+nkYQtYV24aJwWXLwvw1rlaXpWBYBOJBBY9r2TqL9ZipqYr2Owz6L9
	Y9R+bcNo25YcMqfLX/XfiuLspuISoV/mfWTwvuvpLpxLmJpsjg6yhibzTxKTMm07SL+vCRRZA3e4Q
	cbUv4jXxxnpISAIIE1nhhArEV2/9w24QA17+7u2rz/DHXjnOKcBADBGVpOufgg0NYiHSBkWuRTgqV
	+tpj/hdA==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xel4O-000zAx-2L;
	Sat, 19 Dec 2026 03:25:17 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v10 0/2] HID: intel-thc-hid: PRD tables after DMA reset
Date: Sat, 19 Dec 2026 11:25:06 +0800
Message-ID: <20261219032508.11-1-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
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
X-Debian-User: emfox

A DMA reset rewinds the receive ring pointers without restoring the PRD
entries.  The driver rebuilds the receive PRD tables before the engine
that reads them is started, and protects ring reads from table rebuilds,
engine start and stop, pointer resets and buffer release with a PRD
mutex.  The second patch skips an empty DMA read so QuickSPI and QuickI2C
do not process a stale buffer.

---

Changes in v10:
 - Renamed enum dma_state to enum thc_dma_state.
 - Added Reviewed-by: Even Xu to both patches.

Link to v9:
https://lore.kernel.org/r/20261217130443.11-1-emfox@debian.org/


Emfox Zhou (2):
  HID: intel-thc-hid: intel-thc: Restore PRD tables after DMA reset
  HID: intel-thc-hid: quickspi, quicki2c: Skip empty DMA reads

 .../intel-quicki2c/pci-quicki2c.c             |   3 +
 .../intel-quickspi/pci-quickspi.c             |   3 +
 .../intel-thc-hid/intel-thc/intel-thc-dma.c   | 116 +++++++++++++++---
 .../intel-thc-hid/intel-thc/intel-thc-dma.h   |  15 ++-
 4 files changed, 122 insertions(+), 15 deletions(-)


base-commit: 4f048c56c2697000105a75c28b918ae76f11fcef
