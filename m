Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512705;
	b=WZ8yjsV2erO3MspnWd3nW0jgQTphgEpYtn2Y0C+q3e8+jW+5mkU++CrQBMLwKM5xcpp+
	 Gz930US6Qose8d+2/3I7OgB0f/8beeGVWgQrt8P8U64yjaXKAN6eIz8mpMj4xKVIdoaSx
	 EQ/aIimKUtbLEk7w2asPMwylgw+2f6T5tBMGkmxNuAZJxVa33SH4lTrsTAgxNbwLDVxbV
	 Tuq4U6Ly3zRXvH94OK7/BfgimOd/WSoqS8Xk1yb2BLs383ZYaXQCPLQuqpfpTKfZDX75j
	 i9XdvOi8zWwPymtM6w2QVhj/yDAPV6GTHI4ddROe4toV8D1bkL8VQ91CKxotPwKUDcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512705;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=MNthOYm1/Dd9BINd30F0vhICIXmbXINUgl0q2b5Cs+w=;
	b=vAb6m+DilmpbweF9haCUSykz2EuKb4VerUssY/z0RVXJGEYRMhCJp1fiiw2lltacka3B
	 165uLNvZ9JUUzKniYfiTrUs00LsLLVNT5yV3j9hpjm0jVrDyXKUMkCzXNCMWZFoo96UtN
	 ALmL9YH+c+ty4ehY62RaPLUxjd4kYdgBhJQJmGSiLIZa5C94La2a1d/0wnWIOBgQbwr7f
	 bKlODljheb8NI6S8Jg0hE0nVZOt33LqfqUUfkarUdvmRxoX1r6aDTWeVv6f4VS/JM+zAq
	 sYKxcljrjJ/Nb6BPmShSnuk5Qh/ls5IQ85gKkrbVcagVL8p26B/HRfSCF/UXo8e32yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=MTLeoUMp;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8005D606A323;
	Thu, 17 Dec 2026 13:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8005D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=MTLeoUMp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=MNthOYm1/Dd9BINd30F0vhICIXmbXINUgl0q2b5Cs+w=; b=MTLeoUMpR3nzQ7PJjrFPAlB0AD
	09VecQ4ykOjjIMeBdN6Dv7e4LIY4nipJVy1vswZ4TRt5ALIEaEtNbF2d0rRM0vRF5Ufp/Iv9hRNNj
	6rqvQp3JN9JPysntUxFb6PS9gSNyqRdLB1pSpxyiB4wwrOxSDXyYlCgM2ztrQNoImes2VE1sv/MT6
	yGGOcwUWvyOdQC882JwVFoyrii2x/xB4w8j0E7e9Xsv+HR1/s2WmTKeqG2KGofyNJ3vQxVP7AA7m3
	0lic+7oRaUBRdhy1hrDsM1EGQtPA31YyZ279w507JihglfDYjQiIz+/GiN5gu+c40n2yGflIbgv/I
	99XMig3Q==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xeBA9-0061vm-34;
	Thu, 17 Dec 2026 13:04:51 +0000
From: Emfox Zhou <emfox@debian.org>
To: Even Xu <even.xu@intel.com>,
	Xinpeng Sun <xinpeng.sun@intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 0/2] HID: intel-thc-hid: PRD tables after DMA reset
Date: Thu, 17 Dec 2026 21:04:41 +0800
Message-ID: <20261217130443.11-1-emfox@debian.org>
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

Changes in v9:
 - Rebased on v7 onto for-7.5/intel-thc.
 - Replaced is_enabled/is_started with enum dma_state and renamed
   reads_ring to is_rx.

Link to v7:
https://lore.kernel.org/r/20261117105427.319242-1-emfox@debian.org/


Emfox Zhou (2):
  HID: intel-thc-hid: intel-thc: Restore PRD tables after DMA reset
  HID: intel-thc-hid: quickspi, quicki2c: Skip empty DMA reads

 .../intel-quicki2c/pci-quicki2c.c             |   3 +
 .../intel-quickspi/pci-quickspi.c             |   3 +
 .../intel-thc-hid/intel-thc/intel-thc-dma.c   | 116 +++++++++++++++---
 .../intel-thc-hid/intel-thc/intel-thc-dma.h   |  15 ++-
 4 files changed, 122 insertions(+), 15 deletions(-)


base-commit: 4f048c56c2697000105a75c28b918ae76f11fcef
