Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679252;
	b=z623pc+ghdSM6vABWDZLTkbW8Llaq1KfpKfgkkI6oitJjv10yyEjlahL8q1iGoZGkwqK
	 GCAw58x37RPkG/jtwk9camU9br6ELZ8rdlU14GmT8MOOH0Hw0XObvEAY1/aSd/ocvhJXQ
	 6QQH3Vh0WGev/d4elCzq04SOs+6v9GoUmq72RqU7Qq8Kcyp6qBxVHYP1tw9IZUZMSuaUZ
	 wUBTJwTJ5v/Q/b46Vw1WJb5DMAUtf+JgdIfSBDUk8iu5hWti3Wqhpd+ST5nxs33xXwOn9
	 co7+Y19b5i3fU1B9EAytkCvsHl1GMuInFWh/vtU7DK2SNfjzoP0/i1UYWpiRJ19GY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vFBwoj4SIhjU1RSZASWJWJCrvII87WpoFFKgSuC7KKI=;
	b=KcgxZdAtPAAKIC0CW6JwQkSrD7bctti4om5qYcM/pzhyPKCG3cHfdiL8PsxsCiQ8LrkR
	 Oh3FNmZJ1z6wtJ5g1oVT+dg++wHw5SeenrsQrSg/liozlOw79d3X73v+EHSTXkctIBZxs
	 J+u9jRLTBS0hOmDDiZ5MqwPr0O3xQ0W/kGjteA9MAPdWwurfkWsxdPVShNtfMYtDjjN5Z
	 mWI7HsbxBL9bb5TyhMMtBZHDxDSsJMM3CePy5cH4caijW7aK9UARBaFutJEs9pD0IL4kp
	 RLa78k80dlRyunBoS8WExAly3kA2y70KuE+mn5FNErllGksuuYJQq3w85UT/GTB4a3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZQSb0ooY;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8C5606A31C
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 21:34:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8C5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZQSb0ooY
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f12565so2735068c88.1
        for <linux-input@vger.kernel.org>; Mon, 07 Dec 2026 13:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796679252; x=1797284052; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vFBwoj4SIhjU1RSZASWJWJCrvII87WpoFFKgSuC7KKI=;
        b=ZQSb0ooYmndzM/YKILi5w/p4P31wW2p4pHi/ndVIDOr5atzPgW5SzCs2T6MxKXWSbL
         hR2xLt4xAAq76zMFW3Uht90Kvql2bMhJuatNmNAq6A45cq1/cLBgTXkKee69mA1/yg2D
         uOfRW9nXvgEZoW2cNt7QP/Sr5NZdhFcnj2pIyxKy7OotV6B0NWBpmQ+VU3hcIiLKGARh
         yqEKgpE9bQUeCigoAFWoj2hc0QIm0Of15/SKw8LaB9zupiEDKm3zHQnOXe2qf8Lc1TxS
         korXAnhvM2p0LgC+pEoAkzxTXSYdSrSpUnyMWdYkv4HaO/IGySNfiZCrHCLzc1duJYZF
         TZZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679252; x=1797284052;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vFBwoj4SIhjU1RSZASWJWJCrvII87WpoFFKgSuC7KKI=;
        b=plfeNvj40jon1dCEi/Qwf9N/llC3Qxr1wIqWWRrfIuddP8TgmUwwqFfTG9qNs5DgNU
         xBIHBPLW+hf/IsCKHcsRzoSKHKp08kkoSRT0Pw1lMxov+se7+DcCAREZJU50Utq3qUtk
         iK4Q5glOLfLO+2jseSMWAmCw0s/zwIYmS1DFGJ5LCPMSdUF1K9WvtCou5PvlJezvd9ua
         Cy+e9tWhPI/T55TeuutoEPjPOBRZbLE86tZi8rwboXQZ5tAb80AumDHTTBeGnD+A2+XQ
         SYV5elNymkkXy9KRt8TxGSeEXtfDUEi0dvfNDLLCtAe8//p0LpNyUrFY2b+aB5V3oCJG
         VXtw==
X-Forwarded-Encrypted: i=1; AL+hErHJbwNdgdZsne3cXns2eooq2whuMobAFeDbbYyxWI7lUit33ZqUjsCCnnoOjpsmqLZ1lS8Uqk/yIY3r5g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mk4gDIZRUwvx/gdI71iOvAcve4hX2zHgcIy97S7+gddcVqE6B
	tV/ROyUkFaO9aoteDPzzvZyQPeF/HllmrDGqdqY8sd5PqxfG1ncfptypQvch5X4vr5g=
X-Gm-Gg: AZFdTZdZiWk5AsyhaW5e9fBtBPoc3yEGsES1NEzPRMKlldfRiWkQjdbxbaObD3JXcKJ
	8YmoDDxAYtOfmim4NrRGwIT7ZzylTToua/WrHT+gazdqLT5mri1RIA6N0Cly72vTJ/2wumDotHC
	dbmd8HhsqoCpW8mDJ6LyFMjs6gy72L/Zva2BzsO21MwDPb4IvdVqjRIShCNhvvvbZlhGII/6peW
	KFt/8yb010gJdVoz/QiX5xZVoTKE38FshfNJj2SyHeEXT41CE9XOZRGCUv88GXdhjFFDlXYkktS
	BSes1X6lws8HYxv+MUrHB150osaLZfcuIg2SE7TuHNNDsuqAY7+GDFOjGER+5SfT5cdVSeqEZt4
	zKAw+XYBecB5iGh49YFDJPheEpNBU1z4VLkPC++YgOG0bRgNP7O4lWvgHDQ1sm/RyxbZHV31RSs
	QOAOAkBzpwIoMuX29WNenzdYLoT+6YgP7t9iFEnPFLu2gTS4JBMP+BY2lTZ8HlBuBYwxy0ft1Sr
	c/dWxcAofwcIYq2dye9hGBG/gcEk2zxCRWa61fQD2MgrNgukrlFpLAdla5j9R2y/337/Qwn9IfY
	dKIbKHvONTteoHlWn7uwYXi/xvAw+BNPYSNsG8AzFZtGXObrYdyyLQk8Uu4uKNh4yQjGNw8ZnvZ
	xTifF3qQYVH47t8FntVDa0L6/13bWnak2cDK3+W4tbHNAxsk1
X-Received: by 2002:a05:7022:ea8d:b0:1b5:8265:33a7 with SMTP id a92af1059eb24-1b5d7115820mr11356093c88.17.1796679251645;
        Mon, 07 Dec 2026 13:34:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm38566630c88.1.2026.12.07.13.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:34:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 0/2] HID: uhid, hidraw: convert to iter based read/write
Date: Mon, 07 Dec 2026 14:34:10 -0700
Message-Id: <20261207-nowait-hid-v1-0-78bec4a8b6c2@kernel.dk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBBA0V+RWWtiKp6/IhZVg7EoaeuRiH9XL
 M/i3gscWSYHdXSBpZ0dLyYA4wj0pMxIgvtgkInMUSaFMMuh2IuJe5FipbIBu1IrhBCslgY+v1n
 T/nZbN5P27wHu+wFlw8dobgAAAA==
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
Jens Axboe (2):
      HID: uhid: convert read and write to iter based ops
      HID: hidraw: convert read to read_iter

 drivers/hid/hidraw.c | 13 +++++++++----
 drivers/hid/uhid.c   | 47 ++++++++++++++++++++++++++++-------------------
 2 files changed, 37 insertions(+), 23 deletions(-)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261207-nowait-hid-319a5f1b8ca1

Best regards,
--  
Jens Axboe

