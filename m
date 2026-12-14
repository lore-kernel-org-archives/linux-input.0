Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292313;
	b=TfnbsUnBD7j957qEgN86+ipTlIX+Sy9p5yLAjkEEnhSMLy/FzxcpDFcOQAL3/tf/sNW9
	 fYAhsWknKKVgrEHGn1QEMb1EdmwSoVPuXjUv91VBcPXykz3ozpKibfFWWSemhEq0xHUjk
	 a+UsrIx9QD49DgG4IXJkkS3etQPHMHmHnSlYZYKZZKdyJxVEigDN2rDhc6zUhu+qorIEi
	 PB7LOIbyAEt73adqbQCdNYsxfG/bmkM7dJ7IKa0Ee13PhFsw6kMgLAUkab6ilV+a2199x
	 zEMbIgpDrw2h8CvjeO7r+o7POvoxN6ElnnH7RIv67ETCo4E7imDfMyjRrHqVVYuQtrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=VIsQXJQErFtA4314fss++oxjPGe4MSgAwO/ZMtFDZPA=;
	b=YJ7T3QekLf6+0jTCfCxUScBAApov2ZTvkH1J5jSRBQkgxas1koh9ZVhaL06NNRlBU9Ys
	 aKJDPDCrhPX5iC5ye5Fi8DMP0jSdQg99lzRmkJ5rBZyth6dNKPyJRC0F/5paBD/9MiBOC
	 BowCQH8fVt2B3D563FqDxBaS3yIq4YkZfgvsei9CQpgOfcfEDhEOVSwWId+hPlJc5eEbN
	 9kID6FKkDeobxjG4Z5d5gJNgfO1Yr29nS4gFlCd6n9UrQ77dviDOSaGZDV1GzyHEUqPLZ
	 qjuWocTCgGz9N6KxB0mOhamtR63q7XDjmMz7NLVIvkGSAh3DPRhsssZhuHv3bMiQ5DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sRevhCfL;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C45B606A31F
	for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 23:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C45B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sRevhCfL
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso79088b3a.1
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 15:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292312; x=1797897112; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VIsQXJQErFtA4314fss++oxjPGe4MSgAwO/ZMtFDZPA=;
        b=sRevhCfLI+BNXKTS29GgzRMppQPQMZTN1BOFHorFw+3vBy0DMobiFDKCTvwsK/0cm9
         lKpcfYAupJzPxuPi7hlaV+ba6rpfkwcvsOx3pVtS8rbOhjzdd9EZfCy6jJxeuh0tfEFB
         1vhh3GI0fY0YxUnc33Ly0CXULt6GedpXfqGCjYKG0vPx3su1Cnc0NrMDBFq9wPSCbf/P
         ALLm7V8YNDZLNu7dIwzZKU4qZNr6b1rOJkaWHUsmLjCU199qVcegUAYXbfN7dJC+oNWF
         /Uqwl6CiHIYbtjcq0PHZ9OMjGRKW2zFim4vm72z5yCVEMOVwyvwa4NcBtU0TTLBuBewJ
         tobg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292312; x=1797897112;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VIsQXJQErFtA4314fss++oxjPGe4MSgAwO/ZMtFDZPA=;
        b=NDVmbC310uJVBCWGnHQaDsIYkXHwfZHC8eUCBNGq8SRkoWcmheCFx+BIYmBSJNxVuh
         jeQgibLgRVxMlfAUGMILwSbRcasviyVKV1yYFcJG2l/7kzlxqz7BEGTgwdp5qRL/allR
         mnWKJ58/Eg1cE9FMnj/8aktOlSQ3CGtswQZNZ3rDwW3pvnmxwgDbBqeqmeXc9eaTHx6Q
         wOgAyt5SoOGCkkscIHDo+J9d7MapbsyqTkN3gFVDz6d/Iw9J4F+4v7rLqT90W1rVYxnk
         fJB5Q1D0F/mRCjkurK+hxtgTod73B7Pl/EHhe2a9VnWyKUqxkltMUs2H3bupB4orQ8mx
         gPBA==
X-Forwarded-Encrypted: i=1; AL+hErED/1zYwVStvozh9CqXrilxYfdJbS8WTVt9uCfzmd/AjJlCe5/jKCtdBkHK094Wlp79XfthR5THr8VpLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlbMLSbeh6SrhBaPwUEpNRl7X8kqCKIWc6OFwMlPcYK1EWahTV
	dS5VzGZMrRQAIuwaU4NIaktHrBN2xZCqnomoHEIHej49f2pItaV17O5AmZ9dKT5q4qk=
X-Gm-Gg: AZFdTZeL7t8fEuLBNyQf0atBIbOp5t2/JiN41UJhVClhQUtgmh2hpn6i+w4ZtdLDvUI
	IrQLHtNf3yZObgzEyJD74YdAmcolhWZzZX0HdDYlQic4bAqN/tPf2Cz+848kVk+rG/JcYBn5j7T
	JZai0djqJNhyS52s8JROyi/OTdRYbrMoWyaGjo7dw8X8VfxGVe1Rn8/Cr1Yp0A7geQ9EsOlwI0W
	AhfMlcP8+DUFMTlbJC0S7ee9dc5EayMJNe3SPu6EKd1fZ7rIKec0uLu2CWZFkoWR27N7NtXu5B2
	J2wOXlCqOsZ0z8r4U45rtnoZ6jqhBNUJE8xpouoKoBY1TsD5l+8QktvbWJyNNCJ5Z92m7LkNfj3
	H0zBlTN3Cw4QmMwEjTlNOQJupMx6QW1Iqa/2br3sFqAYXVBzIv/pOmbTGXNB8F1CZ5T0e8HAPbN
	qykKYxuRtuuZxHIZBGhjQG21xvdmSmL06fdYK92Wxmmf/UbMwqN19CiNsbqbhZrSmsui89FLKVl
	y/gckUNLkpaFj+vTv3DG0T45oD8FQ5VCO7GNBLSKJrxkucxWFQd6B8+xVD59IuDu97TW8xtwfRd
	/18TU0bH4Nm+L4GLDFQJR029ow5g5hA1HwJT4bJkv2ulDioOsKmhjlNXfLatEqT7VKzmhv2C8BX
	GeiyXNGs9zHwVwsBj6GUMuM7NfwajXWstHyLyOgUMeqimAfHZ
X-Received: by 2002:a05:6a00:6f25:b0:8e0:caa1:f44c with SMTP id d2e1a72fcca58-8ef39db9f39mr341376b3a.0.1797292312237;
        Mon, 14 Dec 2026 15:51:52 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef620fd3b9sm119811b3a.48.2026.12.14.15.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:51:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/4] HID: hidraw, uhid: fixes for the iter based read and
 write
Date: Mon, 14 Dec 2026 16:51:50 -0700
Message-Id: <20261214-nowait-hid-fixes-v1-0-a27ed949ab58@kernel.dk>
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
 vPSU3UzU4B8JSMDIzNDI0MT3bz88sTMEt2MzBTdtMyK1GLdpLQ0Y4skY3NTUxMjJaC2gqJUsAR
 QV3QshF9cmpSVmlwCMkepthYAv5qc4nQAAAA=
X-Change-ID: 20261214-nowait-hid-fixes-bff38b375542
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

Fixes for the hidraw and uhid iter conversions in for-7.5/core, which
were part of what would have been v3 of that series.

Patch 1 fixes an old hidraw bug where an empty read drops all queued
reports. Patch 2 only splits per segment for an iovec, as an io_uring
registered buffer is split at page boundaries. Patches 3 and 4 make
IOCB_NOWAIT not wait for hidraw's read_mutex, and wake readers that
failed to get the uhid or hidraw lock.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Jens Axboe (4):
      HID: hidraw: don't drop reports for an empty read
      HID: hidraw, uhid: only split a read or write by segment for an iovec
      HID: uhid: wake readers when devlock is dropped with events left
      HID: hidraw: don't wait for read_mutex for IOCB_NOWAIT

 drivers/hid/hidraw.c | 15 ++++++++++++++-
 drivers/hid/uhid.c   | 16 ++++++++++++++--
 2 files changed, 28 insertions(+), 3 deletions(-)
---
base-commit: 138a654d6f049611f6f2265bd54f56fedd2a2b16
change-id: 20261214-nowait-hid-fixes-bff38b375542

Best regards,
--  
Jens Axboe

