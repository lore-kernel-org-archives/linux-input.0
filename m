Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968232;
	b=f6jUml+SJU9H96rtLAw+LAge7dZ/3J4O+3Yee+VJAzhzhgZSGKla9zp4SkBZrooqtZ/7
	 4TFl9f6u+gjEKAPAVsV/VYzq8ij72IeUkZhCjY2GoLuG87OcoDMiHn0vlaxridrMBwovd
	 BS8Jo8C4l7+m81eo+sgteL1c4MInrbti4yvrGLu0U9UqlXqvHEMeooR6Qdy/x02cE/UMj
	 di+aGYvGS1fu1dWDUmswOzzLh+YcH0jSZsRX70/IC/cWtXf6hKVxsqJFXmj5cgtWYztQg
	 64y8Ytge9ZNZH232YvgdOEyOheU5xwqxjYUK2UIKCAgV2J6PcF0tYopHlYFI59PhmZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968232;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ix48Uxupg51T8FTYmBZNVvWxz/hLvRfpBhHztt1+jU0=;
	b=Z/+oZj9dxX74tQoDk+ipObuz6IKSJiIqFj3TaRCdmle5pG/H2KaaRgszl6ZTMUgKUiYW
	 /P+M0k3VsvGtog97SqgJu7IH5qFhmUcHf+Agx7o9LDy44y58sHSzhV0ntQk24L4g2KI1X
	 OyjqZaUbl33QqHyGfmQQ+ife69NrSdDNmwSQWAaK8lAb/qDXt7dtyxY9CdOXsmJnO5l+i
	 sIGhdTc2IczS1X2iXiENBRph8jzbmYiHNG8+88m7Gx9C3I0rHbXWhWOYnLEKekCVcCIZu
	 n8CWaMImxkbydqp0dwf9b1P+79JOPfrlwa0iqkAgBPrOaUbNPvIB1834mKfZwr6vyXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFPCG0Xo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2597E606A339;
	Tue, 22 Dec 2026 19:37:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFPCG0Xo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC831F000DB;
	Tue, 22 Dec 2026 19:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968232;
	bh=ix48Uxupg51T8FTYmBZNVvWxz/hLvRfpBhHztt1+jU0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cFPCG0Xox5NPAClCNflBe130/apIdrJV0DdgN7GDHDvaAHXA14uHX8TYWO+DuGfm3
	 PR9FOXaUCbsaXKDvrFnlRAqVZ0An0uROc4kRDGPQj+GAt0wdgdvyzkqdhKo1w/yrE0
	 3SMx67fNj/p5GG0bb9qJw1WrsmQME+5PcDsLPqSaU/ovraWTqlsXi2RlpcUFbYWc4u
	 EKCr7HqmnFKj9meZIiTawjw8RjzELMv159DwQWHr+4oYwG3SV8J/NgSrKi/FMvV6Gz
	 jUitiB/3TxJNFaMb8SKJcvG+hlyst4TtH+HIR/vBy81rWXB4rOCoIH9tjTaPrADLMm
	 ExlKqYrsRDPoQ==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:07 +0100
Subject: [PATCH 16/20] HID: bpf: flag the device event contexts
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-16-dae7bfb60e48@kernel.org>
References: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
In-Reply-To: <20261222-wip-hid-bpf-fixes-v1-0-dae7bfb60e48@kernel.org>
To: Jiri Kosina <jikos@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: Yifan Zhang <yfzhang23@stu.pku.edu.cn>, 
 Sechang Lim <rhkrqnwk98@gmail.com>, Xiang Mei <xmei5@asu.edu>, 
 Yassine Ouamer <yassine.ouamer@proton.me>, linux-kernel@vger.kernel.org, 
 linux-input@vger.kernel.org, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Benjamin Tissoires <bentiss@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=1985;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=GZQlJqocFgz4HBlZl2Ag62cVj2TjSlLYh7xsPFX5BDA=;
 b=y1FZc1ryg4WZBtURpEe+7XFrZSwXCfWEYpMsGIIG3NoE9jkGxUJbzDbrCpn9Yk+tsYug9VGm9
 L4RzyoIKgP+DDWlPw+JcstcQwARMnyib3zkWnKwMZ1WNkHqALIHOsLw
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

hid_bpf_try_input_report() finds out it runs from a device event, with
driver_input_lock already held, by comparing the context data with
hdev->bpf.device_data. That ties it to the buffer, which the next
commits rework, and that reads it outside of the dispatch.

Set a flag in the context of the device events instead, and check it.

No functional change.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_dispatch.c | 5 ++---
 drivers/hid/bpf/hid_bpf_dispatch.h | 1 +
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/bpf/hid_bpf_dispatch.c b/drivers/hid/bpf/hid_bpf_dispatch.c
index e7cab116b57f..95ef35b3e55f 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.c
+++ b/drivers/hid/bpf/hid_bpf_dispatch.c
@@ -69,6 +69,7 @@ dispatch_hid_bpf_device_event(struct hid_device *hdev, enum hid_report_type type
 		},
 		.data = device_data,
 		.from_bpf = from_bpf,
+		.from_device_event = true,
 	};
 
 	memset(ctx_kern.data, 0, allocated_data);
@@ -579,12 +580,10 @@ hid_bpf_try_input_report(struct hid_bpf_ctx *ctx, enum hid_report_type type, u8
 			 const size_t buf__sz)
 {
 	struct hid_bpf_ctx_kern *ctx_kern;
-	bool from_hid_event_hook;
 
 	ctx_kern = container_of(ctx, struct hid_bpf_ctx_kern, ctx);
-	from_hid_event_hook = ctx_kern->data && ctx_kern->data == ctx->hid->bpf.device_data;
 
-	return __hid_bpf_input_report(ctx, type, buf, buf__sz, from_hid_event_hook);
+	return __hid_bpf_input_report(ctx, type, buf, buf__sz, ctx_kern->from_device_event);
 }
 
 /**
diff --git a/drivers/hid/bpf/hid_bpf_dispatch.h b/drivers/hid/bpf/hid_bpf_dispatch.h
index 410ba394856c..ceebda0459c5 100644
--- a/drivers/hid/bpf/hid_bpf_dispatch.h
+++ b/drivers/hid/bpf/hid_bpf_dispatch.h
@@ -9,6 +9,7 @@ struct hid_bpf_ctx_kern {
 	struct hid_bpf_ctx ctx;
 	u8 *data;
 	bool from_bpf;
+	bool from_device_event;
 };
 
 struct hid_device *hid_get_device(unsigned int hid_id);

-- 
2.56.1

