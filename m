Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841346;
	b=wIKtDtl1H2ZpoiYFqhZIqCSwaCDlmJxAm8+pCxLeyBtTAs/6zu6MxrzNsvIwlnIqReGT
	 oEIFUFRWZR5sm1+ohHRowLbiEVeQvoCl4sVtsK0GtvfK969AF7f6EDWDZnpsPxgMn72M8
	 LjHH4IPammP4CLfiL1OYSVf6wdG1U1A4YSQmcdbUmCFmUaO+aRt+fePGzM2HHxfaSo99y
	 lydnNMoYa00TvuMVPw35pgH7kvThCrvGaetw4U7SU5kE7PkF0YO7DoUhlIc1N6hbfP+I3
	 ThTSItJ+w+t2mgeMiWv1yxJCIw0Svp6qa31sB+zjqk3cLq0erOmxO0+HzbTslgit3wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bBDhP5hHtZOAENbdKnPiXhCopvY+85saiWvigveHh44=;
	b=0nQPhM0s/t/+K0vX19arrx+EUUksfwv/wQiP+LZXNCTuhr5zJ7EbqXy4hUTFOY7//MSt
	 LpOs4WWi03eACwhTsuf7amVtCApHGYGk6NhkIXM2CzCy0g8ZvnYM624TT0NbAIM5SgL+c
	 IMsdezw1WYCq0gr8VTQkkUDL7BRP0UgW/3di1MDOumiI8EbxrK+eZi7MPCGi+1WbaHh0z
	 1l0+JWzVLZJtjV+DWRrj5w5IuNBYnuLSvfCaO+ACXMF9/OR7keDy7Wq0JngwyyW5Z2U8d
	 HuZb61lw2wRlLtHuezkf8LzZ6SWhUglVamz8Cvu9nLNWI1U310JE5N4x6Om8b25wSew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nzNaxeSu;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5CC606A31D
	for <linux-input@vger.kernel.org>; Wed,  9 Dec 2026 18:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E5CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nzNaxeSu
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-70b875f6f13so1112048eaf.0
        for <linux-input@vger.kernel.org>; Wed, 09 Dec 2026 10:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796841345; x=1797446145; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bBDhP5hHtZOAENbdKnPiXhCopvY+85saiWvigveHh44=;
        b=nzNaxeSusjiIW1v4mp49/lyuKnTEfHsXfsJfdYEUtwPpZx+CAk/a0D/iqXUoGfuT5W
         bwcdC1O+wVXrgfNSNUWkms0OTrONcQUTgeFmIgDBZp/KrD2W4sp6JGyvDuSELtldHNbF
         E3Z0bWCCsEXUg/uyxddY+2jsNB5K06tk1qCTkZvPQ3eY1wex+6QbOPKuWpzMyBoRbY30
         yDjtq82w4jiR2Umg6KV096szDkm5ruzSZAWbsCZ/crnq62SkZUw7yiMT3dEYyu8Rjlrc
         s6gYQIcxs13E3K8Wxh/zrBQIBntj9TaOfQHYP7rYmbgqayVdCNUxE7pHT3n6thu+/Q63
         5H7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841345; x=1797446145;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bBDhP5hHtZOAENbdKnPiXhCopvY+85saiWvigveHh44=;
        b=Vdq7kETWuzBKyVVWL9/9MoyXBm2u93I1M0Foxz/Tdc/7s/YnujK8XBrpBZdPugcK1r
         ZipeYnvR/LdwwMGMj+LoJfolW3tjZS9e5Q8iKTeUhRSwEurkXiVhVYKtIsmvwOsyXCSu
         mncmkx65R7QfAbcO5w/gRbNBcqgv85AP2xl+C1UvIpwy2r/pmiWBKckAUA2IDIgBgiWD
         /negdPcMTSSF4UCAH19xEB97U30OLDG00XTVvc6t/4AULy9hIaRjpK52+cITzpiLqJ1l
         2GF2yTlSGa45PR/V3RrkQ6G00PisA7iPqsbjUFSGpI0ygrUOTiFTn7CK8xjwy51ZPJbB
         98hQ==
X-Forwarded-Encrypted: i=1; AL+hErFMwewwbjhcdGIW7qQuyqTGwW8KvDKBc6eRorfBDX/HwkqIDuDXnpMAt4lM93iG6Y1VddOWJIw4Jrp6eA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ao9aQ7AxRGyKwEZBebzMdJOxF4aJNFOdv4BA2v5+1PMdYTTbE
	9vlasPGm0JoCbRY8/aBSaZeyzoPIaiTgp8ll+3V0mAMzJLP3s+hWf3U+goTvkjcQalf8fGMtBdK
	5DKI1Kl0=
X-Gm-Gg: AZFdTZdLxXprHo8Uu9PiGOCYLs0x6yD5CiZhPeFv6cvQSEP5Ke0HlKaVF/c8V3Eq8NW
	VlbbPYz4/lS1K1Y7UcTq31lm8AP2uftqccUWoQmVQ8hTUD1vkJ9Z9RIybluK8+O/z8poIlxPJOe
	xi7lnD0/mtIdj23unajpctitgXxNotMFVzWE7oh6T1VoPHtH87um/ij2jzcdj0XG+brjcUTGSEr
	lSxSMghb37UXcdhKhVO3H36DquITC81Uqn+72JpKQpHpV9UBer4kH4vp0/flziucx/xpvMYU78k
	qHA/iVwheS/05hyRhv5+vJWrceEaCaLQrlqiuUmoFL0QMKVTO+fpP7DbIYqR9UmxRcWokl/C+bq
	on6uQEYtrdKqBLO7cqmlB5glJ5csjYfp+47sXUXFwDxJtMHxOxkvMZguZs5XV8Ai4urde/mDLng
	dCJjNJpiJAjN64vX7Cu/BlrclRkKwTEDvrB8JUL8WBGffc1XHZPn9DwOrULn9Sipdd9KRfzmWus
	MphaaoF5MkHtS9go0eAk9ytn8j9gVhbUse54QVSEMtgRlqneG+Cvq0D3q9u2YV+A9NDkZ15eaNz
	aySykzy90UGtVmohn/hT+aoL/UXTwa2RTGDM6k3/WzaX0PfP7waqlqZzrsa0fImc0+Kl8GUq4fH
	Jt5eWd/MZuChGB5trnVrVmT+jmppk74HHMDE3Axj8+tunf+s=
X-Received: by 2002:a05:6820:a659:10b0:71a:e761:6995 with SMTP id 006d021491bc7-71c299b74bdmr2121639eaf.30.1796841345269;
        Wed, 09 Dec 2026 10:35:45 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac8fb7fsm2946818eaf.7.2026.12.09.10.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:35:44 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v2 0/2] HID: uhid, hidraw: convert to iter based read/write
Date: Wed, 09 Dec 2026 11:35:43 -0700
Message-Id: <20261209-nowait-hid-v2-0-6e2d6e83abfb@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Nyw6CMBBFf4XM2pq2KlRX/odh0cdgR0wxLaKG9
 N8tuHV5knPPnSFhJExwqmaIOFGiIRSQmwqs1+GKjFxhkFzWQvKGheGlaWSeHNuJoz50wiirBZT
 BI2JH7zV2aX+cnuaGdlwKi+EpjUP8rG+TWLy/4Ukwzhpl0O61MrWV5x5jwPvW9dDmnL/aFnkjt
 gAAAA==
X-Change-ID: 20261207-nowait-hid-319a5f1b8ca1
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 David Rheinsberg <david@readahead.eu>
Cc: Jens Axboe <axboe@kernel.dk>, linux-input@vger.kernel.org
X-Mailer: b4 0.15.2

Hi,

uhid and hidraw use ->read and ->write, which can't be told about
IOCB_NOWAIT, so io_uring has to hand IO on them to io-wq. Convert uhid
reads and writes and hidraw reads to iter based ops, treat IOCB_NOWAIT
like O_NONBLOCK when waiting, and set FMODE_NOWAIT on open.

UHID_DESTROY waits for device teardown and fails with -EAGAIN for
IOCB_NOWAIT. hidraw writes are synchronous to the device and stay on
->write.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
Changes in v2:
- uhid: handle one event per segment for readv() and writev(), as
  documented and as the VFS did for ->read and ->write (Sashiko)
- uhid: don't wait for devlock for an IOCB_NOWAIT read or write
  (Sashiko)
- hidraw: return one report per segment for readv()
- hidraw: do the nonblocking check before the signal check (Sashiko)
- Link to v1: https://patch.msgid.link/20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk

---
Jens Axboe (2):
      HID: uhid: convert read and write to iter based ops
      HID: hidraw: convert read to read_iter

 drivers/hid/hidraw.c |  51 ++++++++++++++++++++++----
 drivers/hid/uhid.c   | 101 ++++++++++++++++++++++++++++++++++++++++-----------
 2 files changed, 123 insertions(+), 29 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-hid-319a5f1b8ca1

Best regards,
--  
Jens Axboe

