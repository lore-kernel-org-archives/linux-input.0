Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950754;
	b=VAWTmB3EbJXToociDl6GJY8/f35B5hMgIincmeqQi9Yy5PJw5IULfIPMd/QMYE3og4zt
	 IZbsjdy6b5+5yQKP86ydKcjGRRjd0B55pfkq0wlhv6mTjHvq1b16RQgSIGVtOJ9d8P6gF
	 eDHHQc4QUapIL48ZOSfqeEFSMhAcHBwtD0NqCz8ChelqHRitDGDmJcb/reQjUy9MdeTQA
	 bWDq8dDUMdwFvoFXkQqJV1LJ0nnHZRl6ckMsO7ghToiDyrbwTyQWxd6i0PzGTJCmzAxHA
	 9TH9Dm7oqH9lRYg7jG4bBdJA9RZ7/cXIssRIdqh5TnI+s7RY7U8aOYN4ybHeRv8sDKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
	b=yP7IK5Df3EZy93maDCGyR5tc94WQQJWJKIaPi525i7m95ifUdipjea+VrkJoNPy9GdKg
	 6VFpnBDOz6l3STndKcu9UEU5skVtbmbTYcRGkNzeL9/oFJIJ5DUSOS7IS2YHHXIOQahqn
	 kIn2C2b11nFPWFS+ssAYb2F5nCFUCDYXdll7opO7QHm8nG7k4KWQaoxJWHj/XwqcL9vDl
	 tOuqw603YO19vpYiyuW2sTVUrov/15gxMpKSSdHWg9CXETmUrqyM7pm6R3PMeOUNmUr+9
	 q+ZRyQ6tQ0nSE8mD834veK1bwr4uOfiF7n00S+1ZBnZzptFh4D14RhgwqgX46VYXEzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AujgE4YN;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C5D606A329
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 00:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C5D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AujgE4YN
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so945390c88.1
        for <linux-input@vger.kernel.org>; Thu, 10 Dec 2026 16:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796950753; x=1797555553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
        b=AujgE4YNrEn1JI46OnsBuLdw9DklryIXoa9JuQxDJmh4sXHQEf7NrUfgTr4fitRoAn
         vU4qOApHhidhrz6BgeR8+NLzQsTxZCoCysmP3y0x2c02jIc+ZE42JNL/ths8cymsMo3m
         4kzaosry34YaePcUrBFoN4bnyZnSqBSKyCIF4VXtgyqKnSoGoTSaxl8MmU7QwZ4hmkqR
         3UMkpMuNKXNV2eo4Z9k5jOK6FZRQcCKKyrAzqoKs0SBicccizkSB1WqVxR31kK/V+w4e
         ANwjwC63oql+lSyd6gzeEOEW8bKunZSy7XYdN5PzsvzEAKYzXeHTjlBQvtQ3PvhjHTEG
         /fqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796950753; x=1797555553;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YNNNdyECQy1JanUbPi+BllC/PTaMHGwWTsslJbI2IQ=;
        b=sQmjj5tsu4UwQkKRCM0761IeDhcK6BappVQd1Hbl5aWgxVyy2PpVu68e3wekcAuY7x
         zNJ59ND07fRde88jlCondWRto6vje5ScdsrK9j8YLTnZXGiXKFZ3YWWj0DA7Vrepi5v8
         /kaeCL2DcJFUxXStZd1QekEV0prSFoIW9k/q+4NlW+RHcCzumduQvCRfyqHS7JbKYzG/
         oatbsc7bZxC66P58YGFRhAs8BLWjWfeMEWBIsQuD19x5PNZ0XJOJwxQKeAlIHCboi6Xz
         YsY3c0rrBTc+QcrSQ519inw6jR/hpLsr/RWIXT6owQOQElEsBD16knkV6iwk6xC8wfAX
         MyGQ==
X-Forwarded-Encrypted: i=1; AL+hErG/N9GsjomTzuCae/EzG5g2pmA2fi3MhW8bw2sSysX9/F3JgGhY9miqBx3/PcP8g0s1zBW3jeBne76AWA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/dcsK3jaJhpqQBUJgvnam0hJHY1Tmr6PawTTP95PuH6NMAlKPj
	ac8+Fed4Wclv3HjE9emgob5ycKzH1FVUgTwYe0FcFH8iyY3cqD/1tSPJ
X-Gm-Gg: AZFdTZeDClIAaX7xg/maT+eAlf247uJfcRZf3JrlPj5ekrItT+/mCPAykjdxugOiFbS
	EFPWbToizU7JMfmHQSyP0Yj57wEBjaXitdceQLy65/9SlCPKrXRpj9iADoOp/P+1hObzrYF7gfw
	E7r2SQ+xGdi6TuCVOX8WZ+CJOadoMgouXfWPrcDxzeH7vZdD3JCC9NfbgDsacT7vAlcUG/INdEu
	Xj1f9Xab2yBydy4X4+jj4BFVhZDtKNv2K26g7SvIeLmNmreqJT1rUzph1NhY6OPeb5jhHI//Arn
	wvu/jqELLqM4QNWbRuX2dxH0XSmIV6/u1SFGqXMRCw8fNtEoS05+c8gg/X7WkL1561zn1aOmKaQ
	+zad0LBIjeC/nErPvpWGpd9tiHhk95bIaMfbWNvjvBTx4xOyP2KVbuZqPD7tlcG0U6lzi1P6l9h
	0qxCUDSKBHlewDGd0hlk/ohhsndQ7DGIylabDyVBFW5uKGiq0XaX/imECJB99J1vDvk+LGRUpNJ
	/9d/ySNjPQbMPWin5W4rL0cml7Jrsnx7GLuu6NqP7iBkPU2UNYBZlL2W4h2ufMjiFm2zHm2sVdi
	kSuIlPomYtRHJNWH3m804pKQkqHP/Aa3GvpBxCk5VDNklHBCYvZdyFtGqr3VJdO/kRxl/aB3Joc
	Bc3y9/ab7n/rn26F3B4vL9rK1Pe2euw==
X-Received: by 2002:a05:701b:4513:20b0:1b6:149c:725e with SMTP id a92af1059eb24-1b614dae056mr947998c88.14.1796950752707;
        Thu, 10 Dec 2026 16:59:12 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c203sm99542c88.13.2026.12.10.16.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:59:12 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: "Pierre-Loup A . Griffais" <pgriffais@valvesoftware.com>,
	"Derek J . Clark" <derekjohn.clark@gmail.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	stable@vger.kernel.org
Subject: [PATCH 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Thu, 10 Dec 2026 16:59:03 -0800
Message-ID: <20261211005908.1162868-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
References: <20261211005908.1162868-1-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf208c59ad ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f..c33cdf71926d 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1749,8 +1749,11 @@ static int hid_gos_probe(struct hid_device *hdev,
 	}
 
 	ret = hid_gos_cfg_probe(hdev, id);
-	if (ret)
+	if (ret) {
 		dev_err_probe(&hdev->dev, ret, "Failed to start configuration interface");
+		hid_hw_close(hdev);
+		hid_hw_stop(hdev);
+	}
 
 	dev_dbg(&hdev->dev, "Started interface %x as Go S configuration interface\n", ep);
 	return ret;
-- 
2.56.1

