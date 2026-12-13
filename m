Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148296;
	b=d2/CDn6bdxbtK33AAZmoeE2V3y/kTtUKhzA88LHKtKwY+OJJryOauhxY8n9TR3VofaVS
	 PDA9WqNyyENDEur55LmDIaqs2TH5clpKxYyhChj2cObRqzDBCjwlr2Hh3b145PmJ9CHmd
	 keEneWLGC+ugGtE3iGwZCW252s5ATUgViLb2shYe4H4hXdtYIVcg03s47QMyvq77m0lmY
	 7P+IE0+VDAb89PxjA7WfcZFTlQRmGtSI1+AwE2pxa274V70zrbLjQYy3M6MrmyYtkrMZN
	 BdWW+BR2TEm5dxamUHyp3JQ+pDdSl0sX1Wl2/WFniVXguuVdfM23oDaAlj3QaUPU3tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148296;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=5RcN7cnh3tyM7fXWBRcDMoBCFtjGlKncdRfU2JnD140=;
	b=S7Am2st7MzQCYEt/ERowWKN+myQV582QM7+FyYET+hQpY9Ld2SkO5XjPskqj7HRsVBla
	 uzSjyqUStLo1AVMDlTqzt05e+MhjOQve5R+E/+jPUuNgkKu6bDQiQ34hWVWFBDCRIRjZi
	 RwyOu8N7BTlLo3HErDSruQUN+8ZVFBtJE14Us9a3C7MZEz/oTHGwjlqgAVf4zhoFFakeF
	 7yH8cd4VFwrPu3hJva9g1OBbBQJwm+B6x3k/GmMV/PaZSRwyZDwjhgEsP9ZZSUHobmOWy
	 B4z1ryYJOTUVRppxA+jrMhu8PT3lMsefPsNr/hjyR1TTvPM9tmnxFzOvdpfOho50V/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schn.dev;
	spf=pass smtp.mailfrom=em1293540.schn.dev;
	dkim=pass header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=KusuvcJt;
	arc=none smtp.remote-ip=158.120.83.102
Received: from a4i870.smtp2go.com (a4i870.smtp2go.com [158.120.83.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9836606A338
	for <linux-input@vger.kernel.org>; Sun, 13 Dec 2026 07:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9836606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schn.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1293540.schn.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=schn.dev header.i=@schn.dev header.a=rsa-sha256 header.s=s1293540 header.b=KusuvcJt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=schn.dev;
 i=@schn.dev; q=dns/txt; s=s1293540; t=1797148289; h=from : subject :
 to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=5RcN7cnh3tyM7fXWBRcDMoBCFtjGlKncdRfU2JnD140=;
 b=KusuvcJt3gd6jBiXA5CqE7+5xYGVvpqhWdhgMcyeaZK6ou1zGNlDvrrvPZc8JhPm69k0H
 miUfKyAFx5w5RCYy3QbofS4617YKvB4NmYSFblnnIrDLVrPolpbzbk1wAJh6KumlMnlcspj
 pL+qhcd7LbAfmbgKrGaVBexYO+qKrAi8WOFlYfhQP/WJghAdZO822QJwAVvviMnnIBjIgEu
 TI97VhiMvceoDgiM3U4F5YDPxY0Y6puTzrioKq19ueguI9kzEI3HoQHhfaU/vs+v+AcXl5A
 XYkTIURvFI3l/alH4pWPZhPaU5+52ItsbtXxB5c06Y/3GJNB/luTeYyYUddw==
Received: from [10.47.251.38] (helo=desktop-sofia.tail6da7e8.ts.net)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <sofia@schn.dev>)
	id 1xceMb-4o5NDgrr47U-nGjj;
	Sun, 13 Dec 2026 07:51:22 +0000
From: Sofia Schneider <sofia@schn.dev>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sofia Schneider <sofia@schn.dev>
Subject: [PATCH 0/3] HID: hp: Battery naming, validation, and suspend/resume fixes
Date: Sun, 13 Dec 2026 04:51:12 -0300
Message-ID: <20261213075115.553207-1-sofia@schn.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1293540m:1293540aeMqBQq:1293540s1iCsoGowL
X-smtpcorp-track: H34dpbAv2aSk.VnzaC2lLv-aO.siHEsARf9RS

This series addresses three issues in the hid-hp driver on top of
hid/for-7.5/hp:

1. Use hdev->id instead of hdev->uniq for the battery power_supply name,
   since the HyperX Cloud III Wireless dongle reports a hardcoded
   all-zero serial number ("0000000000000000").
2. Ignore out-of-range (> 100) battery level reports.
3. Pause periodic polling across suspend/resume and disable work items
   on removal to avoid failed raw requests during suspend and races
   with concurrent resume/reset_resume during unbind.

Tested on a HyperX Cloud III Wireless headset across system
suspend/resume cycles.

Sofia Schneider (3):
  HID: hp: Use hdev->id for battery power supply name
  HID: hp: Ignore out-of-range battery level reports
  HID: hp: Pause polling across suspend and resume

 drivers/hid/hid-hp.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

-- 
2.56.1

