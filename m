Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292826;
	b=ZPZcCINl+QN5HM3Mmonc2AkVVG0nU2mEGB1TS6QIkm4t3Of5r5PSrtLzSUaW+GjgM63B
	 Rgf6n94Lm5vBCas+Pz/f2QkmnQvmlftLYSCD9l7ua+c2KXq3CSytYlPBufYNct54bsUC0
	 Yyl8xPbB1MFIaf8UN7Z6ecyXnDJKn13hOwzDX8/kfmAxjeQScbo3rizdIqcCEYVmtF2Iu
	 yuavt1dynCxpgfYphUSzDZIgx8Yp3ZsV2EEfxTuoyBmakbvo3+TbzsPLOc4g9otZNsQXK
	 bEvQCtRGrtQgDNE//J5G3L3xqZf/5oHbrKzC81f8YKtMIssI7dmpyU0Mk4YG1DRb8ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=16HAsNLMRxEeWV63JoEx66SbTU1ZuvrhaA4P7B5Cd9s=;
	b=gYoqCw/3/5i6Kg5ETPLJ47jyR/BzPV9Pwl7LPjqv//MDViI6GjRQ3gWd1zrJr+i1dV4D
	 oPZzT78Em19+KAepZQI/BOz1C3PR1h64FM60QwwMYcdaxcmyQL2BqWtJ+7pJbltlQC2tU
	 UxBXw1809CWfyEcnlK9ktG7xR3ejDfO81QL21F5HCQPKd2nQdgoXcZdyTb3Ql1gquYMGf
	 hfScUZNa/kaZCeel5q5JPwONuEQe63T+/RGRwfRsnrZ/UUCO5RLhbDl5xtIG6HZV77ksW
	 zTgFPvcVBoMpTWewjSx/4632YdYMGt0lTdxSBO/cwoa0SVi/WiIpvt7VqFKpWghbQdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LAiZonAY;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B33E606A31D
	for <linux-input@vger.kernel.org>; Tue, 15 Dec 2026 00:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B33E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LAiZonAY
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so276693eec.1
        for <linux-input@vger.kernel.org>; Mon, 14 Dec 2026 16:00:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797292825; x=1797897625; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=16HAsNLMRxEeWV63JoEx66SbTU1ZuvrhaA4P7B5Cd9s=;
        b=LAiZonAYCGTRMtV/Cz/Eud9JyfCpjz5Mj0KUn7+fL5+k32n0NHrSl95rEJR9xEqGJ5
         5zrjjnpOCeBf/QwG++x9Ji1AbqjQCCdFYL2fpbHhTeCUGqRo9fwTTWHOe0PQf8W8vY3G
         ZNFfwMFIQG0GWftnVCQSyk9mlfmP0FXvf5DYTfZY5faoCWdpXmvLcRzQocv33LCYZWvC
         sIVanJlusiY1zVu6eFN5WMZ9VuihL+ptxJIhoYSTONpOXflpVT+sTGG9izJHg9v1C9X3
         1+i3vr52AaEO+TZKccQU24eedVC29jLEJRl3GGvH06Ct2ohQrAWKcBKv0QlOh9Wd7uVl
         yxYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797292825; x=1797897625;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=16HAsNLMRxEeWV63JoEx66SbTU1ZuvrhaA4P7B5Cd9s=;
        b=nOMy981v/IW0qlLUQaHwepMxhTjh90DGvVlvshag2CI3AZMXZdUv0dnjLj4oITS5HD
         5uFHnceESSBMzvE8aG3wOApAGdczzidPssteGCAiXfz9le6YNwfhXFQk5WdNIaYWOk+g
         elGGhq6As7Tna08hebgVa3NMrQL9MXq631sl0sc7H7DjzjV7csmZ4/RNfowFZ2XBe1pj
         7bbkFpYVCeb5l2gT92z7N67f1vehO2kCl5BMUvt+ooBn6RBZQraTRhHoMxhJaKRifNuq
         2rP8KqQGEOOnf72CDlhAaCQJAjGYzuxM+7W9WMJ9aM1LRNWAQGJaC5iVRrs59sLD1cau
         K66A==
X-Forwarded-Encrypted: i=1; AL+hErH9CT0rxs+rrodHlQfsesGG8BAf0C1a+EygvMKwG6vjklePeCjNt7pDeKV04n1heeQhniq7c2cDLhGOeg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEEq0vbYdkg8gc44xseH1fXxtiW4PMehWLdzKDrduLZ4R//8WT7
	TOOgaWcXWSwihrx3K89508vZeP/XiJvJu9oAiSR/BTg5rGopmkd2/tpdshHsVkjdyNg0f81p3Se
	yMJbdTUY=
X-Gm-Gg: AZFdTZeKervedxaxXEKM3zUoOA+l7/cAXX+fKAvmJKeKZuheS/kVB855nQhtEk+tizm
	l3x3mUKu0SbbbARkEekWvD8bKvoEnS/30vT2HNwp2I1J16Y6x6SwCXv+sGDcGCMRNwvmnBb4F3A
	2ar1CDGgcrFT4RniNbfwGF10Yw22goTAME0z+eye9NQT3BIFY8MvDxP4sV9dVNrodso4kFSa4cY
	DcxBjcyJZqFEcx5JjV+a2j8nwDkD9gUNYNjpzXGfwvLKzeEFyQ/+H8IkcrTG2LenbiNxqvlGI8w
	HwP728KoTrM66eON1r8cWmzCvN//tBNdCHKZFEo8FkkSmuIrTTQsepA07KbRR8sfJnFjjy9nRmq
	fgJIJLSHnrw3fqlUWdk6oVfoesL7h0/p+EmWRU9PlebOCy+/Rh+vnsIf+M5wwhOwRrdV4EJF751
	1+Dz5VUvth0/Txc7o7h9wiCz1l6LRY3Ol1rL07E/9eMmvOxbJzrT10v+LH1RCPNE9fV1hqCaqtk
	72fvYxApaNokoxOgq2Gq4UBVc0dJSp29VmOapeBDd+SHkqNE6tTTf4q7DfRkHBJxisCj9Y4UxAm
	dgWED8jXiBHxLuSwyK9/6CG8ZwosYO3uubmHCxmVwluP59ld+d411uWsHi1LeIJxf89yiVAtjHY
	1CjwG+TdI5fmSpM/VEE6VEY/VEds2UJfca7eHJHWTDiGnuD44wg==
X-Received: by 2002:a05:7300:b214:b0:385:cf42:9b9b with SMTP id 5a478bee46e88-389fc912834mr9244363eec.8.1797292824365;
        Mon, 14 Dec 2026 16:00:24 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a025f0sm398597eec.15.2026.12.14.16.00.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:00:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH v3 0/2] Input: evdev, uinput: convert to iter based
 read/write
Date: Mon, 14 Dec 2026 17:00:22 -0700
Message-Id: <20261214-nowait-input-v3-0-59d4ea364f22@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBQFr0K6tqb9UkBX3sO4KPRXKqaQtlQN4
 e4W3BATl5O8mTcRj86gJ6dsIg6j8aa3CQ67jDSttDekRiUmwKDgwEpq+6c0gRo7jIEqaKACYLI
 SgiRlcKjNa81drl/2Y33HJiyNZdEaH3r3Xv8iX3Z/0pFTRrkqINealTXLzx06i4+96siSjrCVj
 z8yJFmCELrWWDDkW3me5w+uvO7c9wAAAA==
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
Changes in v3:
- uinput: wake the waitqueue when udev->mutex is dropped with events
  left, for a read that got -EAGAIN because of the mutex (Sashiko)
- evdev, uinput: an empty IOCB_NOWAIT read on a file that isn't
  O_NONBLOCK returns 0 like before, not -EAGAIN (Sashiko)
- The compat handling for io_uring that I said would come along with
  v3 will be posted separately, later
- Link to v2: https://patch.msgid.link/20261209-nowait-input-v2-0-a255fbfe60e1@kernel.dk

Changes in v2:
- evdev: don't wait for evdev->mutex for an IOCB_NOWAIT write, return
  -EAGAIN (Sashiko)
- uinput: don't wait for udev->mutex for an IOCB_NOWAIT read or write
- Link to v1: https://patch.msgid.link/20261207-nowait-input-v1-0-1d624ff07b04@kernel.dk

---
Jens Axboe (2):
      Input: evdev - convert read and write to iter based ops
      Input: uinput - convert read and write to iter based ops

 drivers/input/evdev.c        | 41 +++++++++++++--------
 drivers/input/input-compat.c | 38 ++++++++++---------
 drivers/input/input-compat.h |  8 ++--
 drivers/input/misc/uinput.c  | 88 ++++++++++++++++++++++++++++++--------------
 4 files changed, 111 insertions(+), 64 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-input-d2c28220a855

Best regards,
--  
Jens Axboe

