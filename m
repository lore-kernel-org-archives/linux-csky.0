Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019931;
	b=D6Iuf5eACewyfv4IHDTAPWFzwMfyIweFb3aJ2PXqwHkVngI+w7VsVGwYD8Y50AtXppEu
	 k6ckxNT1HLjGpNtleVqyaAo59AunolenK05xAfCdU01lX4+MHtA0AtAk0ZPxhvfXAg/UL
	 nQP3aYVkhkZNysKXKGnIESyqEjP2Xctl49rweQ+Od+24G9BwhjcWzL9tRgEagTp5XuZoT
	 QC21IQ/MWvx+DPDQ4IFl4Ifdscmuf9vFpQm+rs1xdH+Iajk8jpz6hI4B5H6AHYbe62OOM
	 fXjFPBuseXnBOfnS2fb8P7cLtC/5F0tEau44rh1sRkqizuz7cZtRT3y1ylwqQYE35wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019931;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=paDaTHkTdB0DtFwlvT/8qdLqUyMV7tONQ136lIHGk+k=;
	b=Hz0Y097V6z1DUPa2+2fTi3hIfw8hW7alF/y55w+85HS5DC1t/pfAQ1HKIx4q9Xd8B1HD
	 l6Y9bK+/nt88ZIuxiIkxnGseSuy1TfBF+LfF+ORN5xxwM9fx7sjRzH1dcGnCSNEStXDBF
	 yuYz7xAQgSrLfvnTr2fTQoC8YshZPAz1/9nancZGzdaxNPHm5bnGRXAUZkdzpUHh8sr46
	 kYiUdEbitmh3GPeztR0853TJGlLn3JZTSlPt/TgCyFtb/me0cuGIG0aH5F99EKC8DAKTg
	 D9C+uaXUdGocEJcDykS8uQ8e49QoZgDmbrnuzOMvT9S24lYyuM4HK9mtkq86rU8yfXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKUq54MI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB266606A31C;
	Mon, 30 Nov 2026 06:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKUq54MI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C8C1F000C1;
	Mon, 30 Nov 2026 06:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019931;
	bh=paDaTHkTdB0DtFwlvT/8qdLqUyMV7tONQ136lIHGk+k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KKUq54MIXMUBaEQyhrnIvdPUmV6KXFv8d/em0XPEw7k0VBsdflFWXPsts6FQccP5g
	 vvh40Ku2srNEdpFxlsMoOBSRpROufhADTVN1BnRRoCfm+EL4TAduE19HSf2EgBrUCU
	 tblO8lqs8Zg+ID/FHjrsZQAS/Jfz/xEtLvOF2uBbYE7uINvBuSOjktpwDWnc5B2io/
	 CDt1fYXxIMRSXlruzD25C/LjA0A3jn/CvylhGT8hUB3xEIb1DIJEAJgadHCLV6h5gK
	 dslq5zlnSfTeRyHlmHc4hR3pozsVfY9Hm3dP20fpAT6c3wSH31jrSkOsfaxtvJ9IYZ
	 PQ7NUUjeGnIUg==
Date: Sun, 29 Nov 2026 22:25:29 -0800
From: Drew Fustini <fustini@kernel.org>
To: "GUO Ren (XuanTie)" <guoren@kernel.org>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Inochi Amaoto <inochiama@outlook.com>,
	Inochi Amaoto <inochiama@gmail.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Chen Wang <chen.wang@linux.dev>, linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-csky@vger.kernel.org
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
Message-ID: <aw0W2Zi9XcDYZ4MP@thelio>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-sswi-v1-2-003d9b8b9588@kernel.org>

On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> device. The "thead,c900-aclint-sswi" compatible is deprecated.

The commit message does not say why the thead compatible is deprecated.
It seems a bit unusual to change the compatible that upstream dts is
already using.

Thanks,
Drew
