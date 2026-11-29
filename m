Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795922802;
	b=og9pFGW5X7E72AF/ANpYJK62j4RVbxiBrm+rRsW73f24UHy9siWtbpv3frzwciKsJfw8
	 OuQ4cNYPhZxfD6ltRgc2dIxJKTQj8fHr37MXfMPxIuRjfrLVS/GKGHJvabaA6cuy8CYyD
	 SX+CoVogqPGe3FAJaWtNgFhJR4Qh1s5J1Pi0GymWnHhR2I1sGxTN0xenALPyHt5XvHFE2
	 06YGgvPIRdzXZAcqBFZmJK3t98dtQ8PxGtQ1pC7XGRyY4dkz1p18gfHr7NcLzgjyFpFe+
	 XgsBT3bvbJZ8R7EILfC6rfdlq4KeklsUkahxmP0jyKtGAqtgsRFOo1Aowuf3Ky9mRJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795922802;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=RrUxRvwdtFP61DaaQHMC7qqTtMMujpjX5ImBEhymNzc=;
	b=glVYL46VzjWMWmK9Yg1Tt/OEfSDZUHEVC/US43ZG7+Rm+qW+V0JlQz8JruFjRw/QE3qJ
	 c9QlIZDZNEsiXE34t8mvwu2VFmw+u0QGofaqClsF9h5fo5N/5Ttz3UPu81lQqt1qv5VSR
	 PbVyUe68CK3/nzOFw1Q5aWfFO2WoCgU5YugMa5YRG/kvWm+j7qCACyhd6j0w4fX9TfvPE
	 SsrHx8kjeND9IZp8GLLdJU+m28kKaK7IY5BUEK1QGMcs8WiK6KVqhbA9tvRjxfeW1Nf0j
	 o7gb1LHV5yfwmL1ZDvy4VQCAGxSTPp/NtYaN/Fi6r/eBBRIHTbIjGWLzEPTZGUvt5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IXgBFfI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23763606A323;
	Sun, 29 Nov 2026 03:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXgBFfI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 728EF1F000C1;
	Sun, 29 Nov 2026 03:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795922802;
	bh=RrUxRvwdtFP61DaaQHMC7qqTtMMujpjX5ImBEhymNzc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=IXgBFfI/DWZZY5wWLoQ/vr4cYO4GCQ/7t4FxLqfye0mDotL8sM+7wE06fHdIwkN/C
	 ZrDVeKBU2uot2yJ6pUAtasStcAlVgqMoGw+Q1u/ox/vjEPVwm/FNobyjfKHCenOP2o
	 tbyyqCQDnmA2y5RgElH21CLmSVY349oMT8lVEzRojUBFbF9IXFgy3jMR3aRzuHHyE1
	 6DGwlyCgQbLeBKr8hbktwkttnaEunuriRvHRXPdFYYqVFBnk7iOiJcZR+rLGfnyKSB
	 eXycXHuxl+8ZV9+KTYlYaS1t+oOjiQUuqHANsfdiS9N853/f9DdziMqaA+atPYuM4Q
	 Td+6H0No0uWGQ==
From: "GUO Ren (XuanTie)" <guoren@kernel.org>
Date: Sun, 29 Nov 2026 03:25:21 +0000
Subject: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
In-Reply-To: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Inochi Amaoto <inochiama@outlook.com>, 
 Inochi Amaoto <inochiama@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 Chen Wang <chen.wang@linux.dev>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-csky@vger.kernel.org, 
 "GUO Ren (XuanTie)" <guoren@kernel.org>
X-Mailer: b4 0.16.0

Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
device. The "thead,c900-aclint-sswi" compatible is deprecated.

Signed-off-by: GUO Ren (XuanTie) <guoren@kernel.org>
---
 .../bindings/interrupt-controller/thead,c900-aclint-sswi.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
index 0b34ed5b4639..edaf3af49912 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/thead,c900-aclint-sswi.yaml
@@ -18,13 +18,15 @@ description:
 
   Following variants of the SSWI ACLINT supported, using dedicated
   compatible string
-  - THEAD C900
+  - THEAD C900 (deprecated)
   - MIPS P8700
+  - C-SKY C900
 
 properties:
   compatible:
     oneOf:
       - enum:
+          - csky,c900-aclint-sswi
           - mips,p8700-aclint-sswi
           - spacemit,k3-aclint-sswi
       - items:

-- 
2.43.0

