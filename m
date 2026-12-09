Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841341;
	b=RfzVzrM98Jjcs7fOBR8m46/N1kUcVC4PxYvXAS+M/q3NMNRu/FBYXbvNWPRxJCt8c48m
	 btRg8uoUuasnO1OVKzEIT4iKvDwb5iXOHzuUqWpBSG72c5NpqchjwDmzS06IiwT0mj2Hj
	 DvwnEbHA6avDTq8By3d3/B57uE5SmrZNskpv2IowGED4CNmrUGbqMHBrMpoMXJzl/Bxs0
	 gOk9eyUwqVFlOHenvHtyRGpIw4o9+xnOC83LpnXtEVTzZDZooCF/46rrEsSdomAahx/xQ
	 wo3TWfn8XNXd1zEX7MeK0ZI3cWfj3d72KweHh5CJXx4zvMnR48BSTRAWp6qLxNkUrFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=NSx2DTVvlyHRMmaIYQS2UC0VB78pQgOjvAtR++4WSHg=;
	b=jxUfKpfaFXvOkg2kca12l+wWkow2rZ94rsdJVt5iJ3Qys9bVvL1mbJkXjYySqXqg94KF
	 d1tJjVrx5NonjEOeEcCTM+RZHx3FfaZSuexfwR+h5GmI93TEP9X2ALBpiIP+WcgYfjERQ
	 /1s5TKosISWXuPu7ibPVEXNo6c3+W6OQixNdPKb2zepiIkVsyyyVdZfLyhNnpMQ2Lvjb8
	 /GA+Yoc5zANwzAvVfNt1GQOZVOFqgvTqh55yUlKRWZ8gg8KIwht1DnrMYy8VscjZJr9fF
	 8dS1zSxzlT9Q4t94055wzsy3oWxXR/tmdkERxirbl+HAfbaCliTegVgh9gUYQJNbxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="YpddZPn/";
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7818606A690
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7818606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YpddZPn/
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862b98b2e47so549539a34.2
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841340; x=1797446140; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NSx2DTVvlyHRMmaIYQS2UC0VB78pQgOjvAtR++4WSHg=;
        b=YpddZPn/SvlgXIrBzacRCMzFIK9nNz9qvwcHOcV2Ogy3puCRLjWdjdBTuNB6aGiODm
         k1g1CkDUHq70n7+N6MgWEhrZEScBddGL893vy6KDvqT7fqfzG1H71LqtTxEVLCfmoiu2
         xNwuy5YvsMuwxZNlevf7UOTW/jZP8iAUjY6wOsvjiG+52SwhW49XnwP19v/6h/baz+Av
         FlxE2dDadztzuMTG+3oHzHTvwHmXVhmtdEnnUx3BxqLbeSaqEF9A5XfFQI3CWtHNQzyR
         2iwSQrauTf7dKJyDT5t63hLALk+5ScJHALHJCerY7mKBUktJhu0Ns+gA7w82ay9hVH7X
         SYvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841340; x=1797446140;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NSx2DTVvlyHRMmaIYQS2UC0VB78pQgOjvAtR++4WSHg=;
        b=d9Xe07mi2nBKUcCauU6ph/C/pps2wUGE7CoPjgEkBzbQepwSys4TmCwMLfDmN16y8k
         SNU6S9Dml/fHsTJXZ03Yggik6sdRUkgn1SvzYJDzMt9e69XKqaK+66+f1Z1A7bQpYcWk
         0ZfuJBFvN5I1S/h3FPLAxlgLpH0df7Ajzrwl7dwNFPkVYxUbqBRj3wseDYB2tmcywYwh
         /5t18eZ9zDm2SdYAvfKUf81OmRtTAlDX1BKn2CbMcUHYlcAlpTuiMy+bMh65DxcxEuVr
         BCltgqXjXVsvlC1cZKYm5WLOIg9/odShedBmHKmzeX3W5mgHKhUNiKU2e7irjX5dpjAo
         Slpw==
X-Forwarded-Encrypted: i=1; AL+hErEx+NQPvM/Nk1NC74wsbUZTeWiUMzz/efqBZM3gVV8pHCHZYouCTtTpg5CL74zbFCKLD8oHMzwUSkPzkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGb7aBeur3q4buUMo9cgDiIwjLfj8Ns0Emcj43dTOznLz+QeXHm
	hGubJJDwgjIH4n/Ifri62FFAs4xGbq58cGZ9/XkIPW4lfUeGuDjQRoLQ/6uhZyEzF9ZBSVGRwjP
	mnJLGjVo=
X-Gm-Gg: AZFdTZfgWcnC0qAGgzusL4Pm26ZKqvu+62p87V/6B/egZa4jrnfeJahAfjgOZ82NZgs
	0o7buRUyTH3oJnH4cw1Dsd1reburjtyz5eXDcvOfV3kFM+X8n9OSuZeCXwmC449WGC5+RbxNa2p
	BErfeB52n0YcPxSzjDEs4GvXAy7nGebqoLnPWsPFh8UaZo/L4yJXa+CQJMpvbtVzXioQ31KIG0U
	EhSVneyYtdJMWFCDChbEdJlET+noJ74BiG98xnh6nnpw8kSGrq0QhKitTR2AkDV6qVRk8g7Ete0
	1q2RreQSFUWerEsAp3rQiSdyah6tuIZUR1EMIp/oKoKKzyKrSq0QRilUgeEcaN96cbuvjnImwUy
	y7zvBLK86+5L/DMNRmABgKhKSzGpSHdyEiXQQQF/TGiRCpb3PzADNEDsFPSLcgmOwUxFF4UYKVI
	dtU6nK3/uf3cE8/as7+BxJQ7DD7ozAU3LZIkE3V4zT4Yx5F7UokTbXGA6Q5Dbla2MNTWgS9KMf6
	QD/VxVpvZKYFwg3kII8iBShj8T1tuLec2KuFG1HvQgW9W1+U6uytABUAQ7+AW7cN7E7l88p851n
	7JLtYkVYWe2IwCLJ+hKipPy11f+d4o3Cn5gk6jmEE2xn4VCoFp4XpT7+k3GHNCaopD0Q0fei/Rx
	pIeaULF9ZC1wlmM65R30TSvxfpv6a6SEbBNqUZmpCCryofCc=
X-Received: by 2002:a05:6808:4f60:b0:56e:58f5:3472 with SMTP id 5614622812f47-57f93e42f80mr3369724b6e.51.1796841339942;
        Wed, 09 Dec 2026 10:35:39 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f9600a633sm2199807b6e.5.2026.12.09.10.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:39 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/2] Input: evdev, uinput: convert to iter based
 read/write
Date: Wed, 09 Dec 2026 11:35:38 -0700
Message-Id: <20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2pp2wiuu/A/DotBBRkwhbUEN6
 b9bcO3yJOeeu4Enx+Thkm3gaGXPk02Apwy6Qds7CTaJASWWCmUl7PTSHATbeQnCYIc1otR1UUC
 azI56fh+5W/Njv7QP6sLe2I2BfZjc5/hb1e79Sa9KSKFMiXnfy6qV+XUkZ+l5NiM0McYvzzu/1
 roAAAA=
X-Change-ID: 20261207-nowait-input-d2c28220a855
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

evdev and uinput use ->read and ->write, which can't be told about
IOCB_NOWAIT, so io_uring has to hand IO on a blocking device to io-wq.
Patch 1 adds input_event_from_iter() and input_event_to_iter() and
converts evdev. Patch 2 converts uinput and removes the now unused
input_event_from_user() and input_event_to_user(). Both treat
IOCB_NOWAIT like O_NONBLOCK when waiting for events and set
FMODE_NOWAIT on open.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- evdev: don't wait for evdev->mutex for an IOCB_NOWAIT write, return
  -EAGAIN (Sashiko)
- uinput: don't wait for udev->mutex for an IOCB_NOWAIT read or write
- Link to v1: https://patch.msgid.link/20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk

---
Jens Axboe (2):
      Input: evdev - convert read and write to iter based ops
      Input: uinput - convert read and write to iter based ops

 drivers/input/evdev.c        | 40 ++++++++++++++++----------
 drivers/input/input-compat.c | 38 +++++++++++++------------
 drivers/input/input-compat.h |  8 +++---
 drivers/input/misc/uinput.c  | 67 ++++++++++++++++++++++++++++----------------
 4 files changed, 92 insertions(+), 61 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-input-d2c28220a855

Best regards,
--  
Jens Axboe

