Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797968223;
	b=Fs3n6k0pEwySsSDwGhhYdAKTJ/caEeLaR2B8PbeKg9yvEkWwP0YIU/nKvVoPQuFxL4cu
	 ZGBhk6bwMqM3N1iagnP1tdlKUzZj8WFm50XbCdH5kgLUAVoF4gOb6J3c75/DwIW6ceA9D
	 8MA1IdOxLxLYtEKeaX45QcqIVoVxdBS15kbzlxwLlrxSAZgxvByaaEd6RyvpJclIiRcqp
	 s5IW1pnv6AeiGfd7b8e6bJG0BeGMOXM2DebmcH+RndXgwBIip5T0VugqMf+1f/GW0k6dc
	 gnhYHUH5JBoTm4+Kw/n++xkBnqf7Oq4QK96fo/AmVNGok3bppej6UoVluImKnbgYRwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797968223;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xUZtKQOfXl2yNlr4WUyUBUeb2Trb75hp8u0GYfW8XU8=;
	b=vGYCvWCeuY4J5ppa+mpmeAz2t875W62mE760tXVDF5V0hN3X8bJ7uHTzBq/As95MWbSf
	 Q2wcxwuhT6gJ7R7AliHMPvsrXeM4irowSwcHsqyeQiAaLxt6wnPXCTuqI3zJTOAf6aaiu
	 Xvah8FBJYSyRfX78+UL6Dl6TZtJoile1Gi12uUMoVgVpPKSFNFQ8yLCTBOZ97UhQWXqam
	 XpXG5wzWVjIItaYF8+z8PAXGTohGBJreCGdX6APq1ie7KuD+NHBmCwa4YnAiLRZ6GXydV
	 PpMw1L8q6dBPb9kpCik2i6UoKBg0KkOcHb/2e9OUZ9MD6KY0Ie0LwitSJEbp6Nx189g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTaOSUui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9842F606A696;
	Tue, 22 Dec 2026 19:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dTaOSUui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73A31F000DA;
	Tue, 22 Dec 2026 19:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797968223;
	bh=xUZtKQOfXl2yNlr4WUyUBUeb2Trb75hp8u0GYfW8XU8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dTaOSUuimxky7LL2pxJvXrl/wxah9ijA/ZIRoFChZUbvDQOW8jyuqw1pDhNb/YAP/
	 M659+hMbkzFfpihpVpXXi/IHo3EO+TJYEX1lWpwj/ybzWQ2ZHEMofdcOfAbvtfOBrT
	 SEoMDXTw69dFYOU5OEcA6FEm52dsYi7OLo7KYtLMNO52psB274Dd1SybkqeGWogghW
	 4UFbtV1N+afR7JCJP1t4ynBouitnmjUJjiZCfmbqa7CEv/b3tqQZ4Fx2EmwJRxJa43
	 BUoE+UGEVzA/qmlrFj/moug6onA27DXO+s9wyxeoJ6Pf/q5fgd3L/L+X9uC/eUQjKz
	 18AwJjqJJXUTA==
From: Benjamin Tissoires <bentiss@kernel.org>
Date: Tue, 22 Dec 2026 20:36:04 +0100
Subject: [PATCH 13/20] HID: bpf: test that a registration keeps its device
 in KUnit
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
Message-Id: <20261222-wip-hid-bpf-fixes-v1-13-dae7bfb60e48@kernel.org>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797968183; l=1763;
 i=bentiss@kernel.org; s=20230215; h=from:subject:message-id;
 bh=t8jsJL00y/gn8FzfstukoKCnJq7oQjbIBJNuzSIzGpA=;
 b=htXblXi2HRGjM3ZkQoYsJhxKmOjqcuR5FfkVrvuXzLJYb0qH17QHp9nuB4aG3defyxh3ZGxq3
 t3NiKbWz4zqDXgQsgkqHJsRxyqu3xf+5zC/y0VMgGYRYHT7ee9goarR
X-Developer-Key: i=bentiss@kernel.org; a=ed25519;
 pk=7D1DyAVh6ajCkuUTudt/chMuXWIJHlv2qCsRkIizvFw=

Check in hid_bpf_test_reg_destroy_unreg() that the registration still
holds the device between hid_destroy_device() and hid_bpf_unreg(): it
stays allocated, off the bus, with its registration reference, until
hid_bpf_unreg() drops it.

Also update the comment of hid_bpf_test_destroy_attached(), as
hid_bpf_destroy_device() doesn't touch the references of the attached
programs anymore.

Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
---
 drivers/hid/bpf/hid_bpf_kunit.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/hid/bpf/hid_bpf_kunit.c b/drivers/hid/bpf/hid_bpf_kunit.c
index 200aa427603b..1704adc7ecb6 100644
--- a/drivers/hid/bpf/hid_bpf_kunit.c
+++ b/drivers/hid/bpf/hid_bpf_kunit.c
@@ -203,6 +203,11 @@ static void hid_bpf_test_reg_destroy_unreg(struct kunit *test)
 	struct hid_device *hdev = ops->hdev;
 
 	kunit_release_action(test, hid_bpf_test_destroy_device, hdev);
+
+	/* the registration still holds the device, off the bus */
+	KUNIT_EXPECT_PTR_EQ(test, ops->hdev, hdev);
+	KUNIT_EXPECT_EQ(test, kref_read(&hdev->dev.kobj.kref), 2);
+
 	hid_bpf_unreg(ops, NULL);
 
 	KUNIT_EXPECT_EQ(test, kref_read(&hdev->dev.kobj.kref), 1);
@@ -314,9 +319,9 @@ static void hid_bpf_test_reg_after_destroy(struct kunit *test)
 }
 
 /*
- * hid_bpf_destroy_device() drops the references of the attached programs:
- * called again, like hid_destroy_device() does at the end of this test,
- * it must not drop them twice.
+ * Calling hid_bpf_destroy_device() again, like hid_destroy_device() does
+ * at the end of this test, must not touch the references of the attached
+ * programs.
  */
 static void hid_bpf_test_destroy_attached(struct kunit *test)
 {

-- 
2.56.1

