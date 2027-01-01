Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798796171;
	b=l0pzMe44uodA4k5XP0YQ0sjusZTFfYuuIHmu+GQrwgDcli8exCXPpfkuqZn3wKknHy8T
	 qf38CE4uz5T6uxR7xVpB8AwRvnxDYshylpHMa4sHEg/MqjM9uNGQPKRnow0e4cAAS8PHl
	 FZu0ud8oLZXIyo7PTry0R56Br8aElQ5oCfNg/8Mkta+8OtUWdKe2Eq2bTqf7LOLl0WEQi
	 OuDbCA7M8YNxVXlp3JI4OT+Hol8i7t4lCRXqx3RITl6OaBE7hmluzeOelqAeI35sOM5UK
	 KfHcwcMKBp98KrxA3roiNsWfVGrRt6PRsC0LQwp+mSYnk7p5ynXoLVb2D35IK7wranw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798796171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
	b=yRazIagI2CKOl6ciPcf7ERBAWshhFQE1ElH6485GyC1uli1YMUfhRQo0ZqYBsv/Gnomy
	 JvJE93SZN9HOK89yoVbSTip1cAe2GFIl+y65VE0VYLlH0kggbKmXH2gFhCiwN/ZLQ8tgQ
	 YBR5zCdxMLCTRwVU3NAgDW5Gx3D/Y9xKgsD3HwhWXbFyjG6SGPY1Jq3zsFAv5LfzUCbpY
	 UgfLMNHuPxDwKsyw/Y6PJ2EBfh32l4l6C2To+rj+tn5ZjKBwjo90802gbPNJd9qaTI1Dt
	 Rmyt/XXMXHvJLKNKu4yJbbePHVyzmHVUtDhryug+D+1RKwb9L3dPLz7XkLZsx/eXgjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0knunWrq;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A94B606A684
	for <linux-input@vger.kernel.org>; Fri,  1 Jan 2027 09:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A94B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0knunWrq
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16199332eec.0
        for <linux-input@vger.kernel.org>; Fri, 01 Jan 2027 01:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798796170; x=1799400970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
        b=0knunWrqQIBi9JTjfZSZBOBNPgu6EU6h4vw+EXOafWK/3meM74qdY5fN1f8gWq6tIt
         GM0B7pb7DDZROdUIDRhelYmf7UZdbB61MEuOPVY6XEr+JXUEiH8RuMERRuiu6tOf0lVo
         scbv8dnXZCwTVSkp4OvY+uDBY3nE0RgoQPeSQmsdmcwNbl9yKMNLY3rZvKKWVkvLL+mY
         Tnoz8bgoq2rVwMsAbyX6XV/MMj8/Yss5d7pDLHuDbhIIyrGmybWG9ZcVi3yUq23ONisk
         NniSPdT5LJgJXJCce/MMSG8T8Ipp35rlA0tdqY3V7dNN1MVNjogvpLOvTjdlfy38bD7N
         D3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798796170; x=1799400970;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2f+Us3NLhteh/QSfYho6FPXa7r/N2tZ/lI8z2AYUn0U=;
        b=XwFZzIPjMS+x6EF0brfn/4A31nLMGMqtpitCRvPmXUpto4bDfCFIZiSuoXnJro5iW1
         tcBjNvNSyG+W7wanYTnwKvzfDuUHWbfSKG06pNV1WKb5652jJa7VpLQuE3OlV3QyUSWg
         y4wPcJXbRv7+pRAcGY8MNcPyJT22x3m9eMooqXXwjrMKf8DF2K08w61h+3AqaCZ7QBHO
         YU4y0suGYP/+pThk0Kc1IeBRZ8oIbGFZyvYfT6kYA5LL0AFcDH8UHPqtXdY4XvkHKkAX
         5UER0mmGgNHuk6gw9QxlHc+FJNiJqutRtkNmPE8KpFWfi5aB98UfkUq1OxWFmNaC5DjE
         cnwg==
X-Forwarded-Encrypted: i=1; AL+hErF1rWSa7h6UwuB4mVY/wFlfNIR5PWdZnlEGCjkGPFj/Swi8FifyQLFmoxi/vRy0xNsSE0MsYXTbHF3ulA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjUE3Z2ikDPdHeaGxi12CZVr0Oi5Icy5ybvYeV22oqJo9fiInq
	f2X9Cp/wE5TAbqVkgdRdHcLTH5ilp2mblelxcA/IieOq992e8GxsulKA
X-Gm-Gg: AZFdTZc78EJCH6qNCibvzFH0vjtzoBS/8S6fE5eiqNUdBUc58Lr/aKDbhMGU5p0NOF3
	p4D7m1fGuhmPfPO3pLErt5fz+qKUFhp/dOFjv+5GrYXZll+PCmzco4p8RLAARkdgI58Gus878uo
	ZwrqoLGzLb7ulV1lmrDSSilBgmTDtJM+GbMkRVIZLzoypwzx0+hRz7MK+FoP4AGzRd1SPdFFIe8
	/wZCGinL40uECM6NNcFJ0J0SU5yX1eR2Qq8soR4mcBA1fDRylHpcdWH91PYU52RNN5zTshBup1f
	fVTTt7rGG4awX5AdGEoB7PdxaST0OW/TMBnRrh8i4zmnUfbiuloCiElVEPh/096+N3R8H3r/f6B
	OGhr3LuD7mtHT2kLazx55kDmbpZ5HQNqpdXU/oxyH0jiU3pW7b+VUsSgE7zcGonJti65XvmZzvD
	fzuldICdx2GvlaZWrBogyy/b5976EV42Oj9kcWgSK4vICUdeNzPWKB6As2umP68goUOz/akkpii
	Nlub+Wrgk5lr3zKFZmRiAQo5c3Z6biH4dYRttQCrAZviRmecOXnRLBhIQHtn2fvXfhMfy/9MVZ5
	07InGdV9mi3E3BUR2C3+TrnxqWKT7xhWJ6kW7Zj9lM8tMA==
X-Received: by 2002:a05:7300:dc05:b0:38a:c38a:aa84 with SMTP id 5a478bee46e88-38b278e3df9mr38444691eec.24.1798796170160;
        Fri, 01 Jan 2027 01:36:10 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm44949639eec.5.2027.01.01.01.36.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 01:36:09 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Ye Xiang <xiang.ye@intel.com>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] HID: intel-ish-hid: disable work items on client removal
Date: Fri,  1 Jan 2027 16:36:03 +0700
Message-Id: <20270101093603.1855656-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

hid_ishtp_cl_probe() allocates client_data with devm_kzalloc_obj(),
allocates hid_ishtp_cl with ishtp_cl_allocate(), and initializes two work
items: client_data->work (queued from hid_ishtp_cl_reset()) and
client_data->resume_work (queued from hid_ishtp_cl_resume()).

hid_ishtp_cl_remove() destroys the HID devices and frees hid_ishtp_cl via
hid_ishtp_cl_deinit() -> ishtp_cl_free(), after which devres frees
client_data, without stopping either work item. If reset or resume work is
pending or executing during device removal or driver unbind,
hid_ishtp_cl_reset_handler() or hid_ishtp_cl_resume_handler() can run
after hid_ishtp_cl and client_data have been freed, leading to a
use-after-free.

Disable both work items synchronously in hid_ishtp_cl_remove() before
tearing down the HID devices and freeing the client so any running work
completes and neither callback can re-queue it during teardown.

Fixes: 0b28cb4bcb17 ("HID: intel-ish-hid: ISH HID client driver")
Fixes: e48bf29cf9d6 ("HID: intel-ish-hid: use async resume function")
Cc: stable@vger.kernel.org
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/hid/intel-ish-hid/ishtp-hid-client.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/hid/intel-ish-hid/ishtp-hid-client.c b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
index 47cc2fb71810..2c8dc7a1ccb5 100644
--- a/drivers/hid/intel-ish-hid/ishtp-hid-client.c
+++ b/drivers/hid/intel-ish-hid/ishtp-hid-client.c
@@ -845,6 +845,8 @@ static void hid_ishtp_cl_remove(struct ishtp_cl_device *cl_device)
 			hid_ishtp_cl);
 
 	dev_dbg(ishtp_device(cl_device), "%s\n", __func__);
+	disable_work_sync(&client_data->work);
+	disable_work_sync(&client_data->resume_work);
 	ishtp_put_device(cl_device);
 	ishtp_hid_remove(client_data);
 	hid_ishtp_cl_deinit(hid_ishtp_cl);
-- 
2.25.1

