Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959487;
	b=06OnXBMfEBSQCLfVlSZRRVVqA7iY6WWe0FE3yA7qE4BcHI8pjnWOhApZ8epHX0A85SnX
	 QnEBAQZzHHCfbfIOlAyLcJNgJ9CxxR1/QbvhvdSfufWpLX5PCYA8/BQ92gJTFydSRgsCi
	 f8f7cb1Hyg0gIt7K9b+Sz7nc9CsZ+P/FDjmeeZ81lkAgDW5SEe6giNAumdITXQ5VijVme
	 7855Rv2OzjgaQrknnOvUk/zkll7fPOrIaEpirFTl10IbkowyPxT/k3FDsyCLKVMV9arby
	 y+XBpvBZ6orXsYU0A3m/mFhLd4Bkm2YompxcXzcsMDXNDnqZiqVoWSKtQS9uFalsv5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959487;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MhIrOVuyUyQeQYzxBmN/yetf5IWCAPImPZCYC9iX1GM=;
	b=Eo18oi0i8lJINcM3DLjSdiviFE+/vGTxsBoKMmr82tBFtlq3ACO4VcF9rBuGzjTulWES
	 734KtQh3HP+LbwdOcwRByuD6NuUtuvk8yPI81q5swNtEQ9cDvqxnh9ToFSSIB8O5Ndj+0
	 v0NsB5wwnrsN37zRok9mPE52Iu0Kp3bL3Y8L16RwbLeT2BCzVoqIuyZPzwkEa5g6KiuO2
	 i+M7b1OWxPkDaz2G4vb1x8XmGrMNCvNE6rbTIxdAUteg350jkxnLmPJEbzFFurbOVIHFm
	 s4MTp+BLb+zhVgFKksuA4tcVyC63/cLEB6r8+6DM6Am6hJt8CSF3rXVet9SejRbTQjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eFl23tOy;
	arc=none smtp.remote-ip=203.205.221.173
Received: from out203-205-221-173.mail.qq.com (out203-205-221-173.mail.qq.com [203.205.221.173])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14B5B606A327;
	Fri, 11 Dec 2026 03:24:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14B5B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eFl23tOy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796959477; bh=MhIrOVuyUyQeQYzxBmN/yetf5IWCAPImPZCYC9iX1GM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eFl23tOyAtO1wLj0W61MMaNKIwNpLeWivd5H5cokWlbNnf+dX1bZWJTCOpYR4N1ii
	 yV57631nRkx721yNNnULnDP0zfccbEM4xF6hQweuosI0RpzZNVjj9oYg8k1OkBnAJ7
	 jbdJmURLo98LqE9oK6Ja1gYPigEVbkjZ3zv8kGQ8=
Received: from HF ([183.15.201.1])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 620234AE; Fri, 11 Dec 2026 11:24:32 +0800
X-QQ-mid: xmsmtpt1796959472tnrfx8a9f
Message-ID: <tencent_5EA1FB93D66F246AD178C1479FD5E6771F06@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25GT3mUgeh7b9/pANRH1Y0ekb42pfIUwjk/Ga4HOjULUX5XJNhGdM
	 QDMjHq4Mxdc0i5qyED3Ajwwz9wrTGOKQ2ZdKYMHiY+LgEJ7anetqsjpk0TbjNWGsbRPDmujaq0hX
	 q3dmVlQMcOiLhR0r0nnqd9pG/qumMufx08/jqsK6TB7jOgEYSvqzP/SEMVf6Z8qJAIN5l+XqJLZ6
	 XroCdgUhaDM5Dg94bNr0UBs6/M+HoYMRLJzQr6CL3tySCh3wFrw10QgQO/7h6NsOANRE7OJLqjav
	 zmwuKzNUUohaxa5fsTQ81Kqjr+LVdJxfG+O5NgLzcWicxt/xF6OO3+L3KBSfumqnpvtSuCyjAbC2
	 8KpugTWVSyoILWk8/jJsp5fMUcrD/dGpbr74PfLuBtIsLY3d06EK9PdLCJA3qToBx2zqYdkDdAzu
	 vxucujIax0ePX78qWoVnlwoW5ORHHyY9SOskb6Rwo/9GHEda8Vbk5sxcjEYxPSq0SKH1qCWKLdlR
	 DuylF/gn8jsghjbKViuvjYt9zm7wAzGdVaFZTbRdV+KMJcpbiacFOiWI+lYz6DzOOPeqkJDHbOF/
	 bD9kLiGYbr2xkBBsEmWfzgtgFiH2nlD+HVJ90i0mlIMy0o7vhmZes7zd6UwHxpGrWm8DXqhfAx9V
	 wA9MOT2OHM7V2BIgdmYZrxHs0U6uklTxEcSjeI75NhTE2RXfPqQ2vKMj0S2+IRHh9Lzy1rhYaCQm
	 9qkDG7LKt0xUxwjXlxxCSChvcm6Wfp6s4REN2veTPcf+O3DMyBKJ+D35UdnlJ/YQxLwKrY/iMeJp
	 BUD0KFtRV/puDfNcFSbjVQkTLww2r9BhX3dUwIlvN/wSW6BiAVhgDCdBC/93AAI0IuYmItfXa+nq
	 5hv96yh2jLQytWxsIJ4HEr0pi/QWmwB9KmrVfVowJhE8nxooFj3v8AxfoGkkfTzzl6UvuhViiXmm
	 i0mzhY483DXObd9ON+nsPJtfgdK6ZSmSe3Fm4fT8B3UE3ywLBzomA063lu42w26/X1zZ/Gzm7xUi
	 A7VN/+t8n0Fpccj3Wej/PMQKy9nWBysGS8ikP+eyVXn6VA7NTysyLERBrHg+z779z3nrUWeA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Hefei <3066883572@qq.com>
To: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-fbdev@vger.kernel.org
Cc: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	airlied@gmail.com,
	simona@ffwll.ch,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dmitry.torokhov@gmail.com,
	lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	griffin@kroah.com,
	rydberg@bitmath.org,
	deller@gmx.de,
	3066883572@qq.com
Subject: [PATCH v7 1/6] dt-bindings: display: add VIEWE 7KF82 JD9365TX panel
Date: Fri, 11 Dec 2026 11:24:26 +0800
X-OQ-MSGID: <20261211032431.586-1-3066883572@qq.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
References: <tencent_C93E80ACC0BEB9083D9EE87E575073C67D09@qq.com>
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

Add the device tree binding for the VIEWE 7KF82 720x1280 Jadard
JD9365TX MIPI-DSI panel, and register the viewe vendor prefix.

Signed-off-by: Hefei <3066883572@qq.com>
---
 .../bindings/display/panel/viewe,7kf82.yaml   | 67 +++++++++++++++++++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 +
 MAINTAINERS                                   |  6 ++
 3 files changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml

diff --git a/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml b/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
new file mode 100644
index 0000000..1ece390
--- /dev/null
+++ b/Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
@@ -0,0 +1,67 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/display/panel/viewe,7kf82.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: VIEWE 7.0" 720x1280 Jadard JD9365TX MIPI-DSI in-cell panel
+
+maintainers:
+  - Hefei <3066883572@qq.com>
+
+description: |
+  The VIEWE 7KF82 module is a 720x1280 RGB888 video-mode MIPI-DSI panel
+  based on Jadard JD9365TX. It uses two DSI data lanes and exposes in-cell
+  touch over I2C on the same FPC.
+
+allOf:
+  - $ref: panel-common.yaml#
+
+properties:
+  compatible:
+    const: viewe,7kf82
+
+  reg:
+    maxItems: 1
+
+  vdd-supply:
+    description: Panel VDD supply, usually 3.3V
+
+  iovcc-supply:
+    description: Panel IO voltage supply, usually 3.3V
+
+  reset-gpios: true
+  backlight: true
+  rotation: true
+  port: true
+
+required:
+  - compatible
+  - reg
+  - vdd-supply
+  - iovcc-supply
+  - port
+
+additionalProperties: false
+
+examples:
+  - |
+    dsi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        panel@0 {
+            compatible = "viewe,7kf82";
+            reg = <0>;
+            vdd-supply = <&reg_vdd>;
+            iovcc-supply = <&reg_iovcc>;
+            backlight = <&viewe_bl>;
+
+            port {
+                endpoint {
+                    remote-endpoint = <&dsi_out>;
+                };
+            };
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06..b3014a6 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1859,6 +1859,8 @@ patternProperties:
     description: Vicor Corporation
   "^videostrong,.*":
     description: Videostrong Technology Co., Ltd.
+  "^viewe,.*":
+    description: VIEWE Technology Co., Ltd.
   "^virtio,.*":
     description: Virtual I/O Device Specification, developed by the OASIS consortium
   "^virtual,.*":
diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb..b1a5568 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8821,6 +8821,12 @@ S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	drivers/gpu/drm/udl/
 
+DRM DRIVER FOR VIEWE JD9365TX MIPI-DSI PANEL
+M:	Hefei <3066883572@qq.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/panel/viewe,7kf82.yaml
+
 DRM DRIVER FOR VIRTUAL KERNEL MODESETTING (VKMS)
 M:	Louis Chauvet <louis.chauvet@bootlin.com>
 R:	Haneen Mohammed <hamohammed.sa@gmail.com>
-- 
2.55.0.windows.5

