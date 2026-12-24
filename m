Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798073948;
	b=I9kH5SEv4unIoJIQa8p7sfMRbqCtICjGEp8ZPmrCunOtCfED5EcfRjNYbRA3/kgN57p7
	 s6MOM0+seC2j/kHT13KYkHldPmcUSten3cD5baqGnyE+v3JQAdRreGY0TrA+cWVMfltxx
	 KiWPinCMeBpVYiubFf7LF/1byYFbd3Lc3qJfQWHsFSEVPQ+hpLwGB2vAquBX0dsFOMJWY
	 buFGny3djKCagFCAe86YavprBJoZ3SVPNkj2ku6eQAt1qSCc1mEz5XZgLboqJCVEAlgfz
	 2qti21K5Bm4MB6FSqXaurDDWvryPycjLHBxUpCxENUs0TBFysDTd1d5JcoX0G/wQp3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073948;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=tlsSIxrhMtLyoQROR7rFqf/ElckpLOJrV0EZ/R1ojNI=;
	b=iyPJmgkSYsc7opF6EaZW9YLVumvJZo7Rrzu6sf1453yokHXbdAZ+ftiGBjiLV0iAexGy
	 ccwF1OQaWNIjOPC/CylPBTziEmTB0F002sRFNh0gpCLGYTnrjHL8WzhfCFEIy3QCgIKsN
	 mJb9trwNr3Qy7/IIpC3xuCihXyeRrBlE/UnLmddBN+bkcvDh86TrHcdoyen5T5tvo/rIK
	 DZeyDOx+BBl+ZQxw/gPNhp1KmdhJPbs+YN1/YvKpzkyPkh3q7Djz/d0PrQCkZHUDnTDrI
	 GzlB1MUQ5NSXv4FfNsH/lecn7EbcO0AcJplO3g8VQDExeZlp084IirhxxzkyUT4wx2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=QKbiwInK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.109
Received: from sender6-pp-e109.zoho.com (sender6-pp-e109.zoho.com [165.173.180.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C13606A31A;
	Thu, 24 Dec 2026 00:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=QKbiwInK
ARC-Seal: i=1; a=rsa-sha256; t=1798073937; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=khPnMxkwMJROszqFtR2CXOpN4CyPx6rJOqT2kemW/DQ3U6aDTM+6xGBgYZ5xuvQeUUyc1mOqY8yOeY9+Z3/kWtuGDb8JdM7FlUNa1ikO3tYOBz2ZBPjFN2OCnezVRK8D9KU/smj0MslbqFkdsiTx25vGueCYeIotl5O2RGZypEk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798073937; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tlsSIxrhMtLyoQROR7rFqf/ElckpLOJrV0EZ/R1ojNI=; 
	b=G5IHtXtiLP3HciUfjbSbb7QUsjx+DM9hDFtOFO7f+nBUp5VhRofv5sG2en5m/Z1O69oOtwN61nvV0U1CK99FIFYaT5iC8/LM2mHZBDkaDt6i71xbRh8GmUdwo/GLyk5E9vTWeuH2mtKS//5g4u7yrFw3eElZGUbAA+duEA5B7Y4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=QKbiwInKeZZ44e9AnoWEncQ9z00bEvO1onaSHVtamKLPzg39HgT+jX1dA6a93Rrs/HD8KI77hcjgM6pbnXXVnSoeK4fRU9rPHc63E9kh+k6SUV6kWCZzEnw+uBCCbmKcRYaQaKCBcNZ3AJpGw0y3Vjtf/q/IAezN7xh42SpAYIM=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=tlsSIxrhMtLyoQROR7rFqf/ElckpLOJrV0EZ/R1ojNI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179807393601359.29925194390512;
	Wed, 23 Dec 2026 16:58:56 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Sofia Schneider <sofia@schn.dev>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Stefan Ghetu <stefanghetu9@gmail.com>,
	stefan.ghetu@nxp.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/4] HID: hp: Add support for HyperX Cloud Alpha Wireless
Date: Wed, 23 Dec 2026 16:58:21 -0800
Message-ID: <20261224005825.1716517-1-brian@bmak.me>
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
X-ZohoMailClient: External

This series adds support for the HyperX Cloud Alpha Wireless (03f0:098d)
to hid-hp. It reports the battery level, the charging status, and
whether the headset is connected.

The headset reports the same information as the Cloud III Wireless, but
with a different protocol. Patch 3 moves the protocol of the Cloud III
Wireless to a struct, with no functional change intended. Patch 4 adds
the protocol of the Cloud Alpha Wireless.

Patch 1 requests the charging status before the battery level, so that a
headset that is found while charging is not reported as discharging
first.

Patch 2 registers the battery only once its level is known. With a
pending fix [2], it is registered without a level first, and UPower then
ignores it. I've replied on Stefan's thread to ask him to fold that
change into his. I'll drop mine if that is folded in.

The series applies on top of these pending fixes for hid-hp:
- [1] HID: hp: Battery naming, validation, and suspend/resume fixes (v3)
- [2] HID: hp: Do not report a battery level before the headset sends
  one

Tested on a HyperX Cloud Alpha Wireless:
- Battery level, model name, and charging status
- Turning the headset off and on
- Turning the headset on while it is charging
- Plugging the charger in and out
- Unplugging the dongle, and plugging it in with the headset on and off
- Turning the headset off and on during suspend

Sofia, I would appreciate it if you could help test on a Cloud III
Wireless, as I do not have one.

[1] https://lore.kernel.org/all/20261217215752.707057-1-sofia@schn.dev/
[2] https://lore.kernel.org/all/20261223114215.2112485-1-stefan.ghetu@nxp.com/

Brian Mak (4):
  HID: hp: Request the charging status before the battery level
  HID: hp: Register the battery once its level is known
  HID: hp: Describe the Cloud III Wireless protocol in a struct
  HID: hp: Add support for HyperX Cloud Alpha Wireless

 drivers/hid/hid-hp.c  | 186 +++++++++++++++++++++++++++++-------------
 drivers/hid/hid-ids.h |   1 +
 2 files changed, 131 insertions(+), 56 deletions(-)


base-commit: 86d355d34e65da9a2d131bbebaa247b6b049823a
prerequisite-patch-id: 2338956a0d2d7d4747ec724119feed6c77207c2c
prerequisite-patch-id: 332855adedc0bffa7209b2d14e883c81aad98329
prerequisite-patch-id: 54602ef82ddfd38ff260b394c2c17f8f092b025c
prerequisite-patch-id: ab51ef29b3029b0cd9e0d1feae2c84ce81e5f912
-- 
2.56.1

