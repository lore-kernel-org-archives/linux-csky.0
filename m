Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799407;
	b=WsZBomZzwda7bVjDTQ6l4nn/qhsZ5OoXIyO93CEZG0w6bcmT0J/MDvwgIYi5hGEuCdNg
	 NjfFuDWRvH1VG/AYRodsQa3UiGAWYxuDCCq96gSwmkF5oOMuUIof8FMGftjO3eg1anvwA
	 Xs0e7hR2hRsJZWxW0mNDpocjBBbVHMsR34j2yXO3Y6QKsmbD0FkwSnkl0uucpKnUoCPfQ
	 CuE7aeX30chEpJ/lgFwXZU3gbgGCPDLSBLjiEwAHgmwxIT65UH+FzqDn1Ax0loqKZXZsy
	 c7eM+czui3aET61dlrwDDgPEvLLzIRiaU3StZKp9FopuxCvhmtnsb6LbEuGCNM5BUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799407;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zDQvw3JQ7WBDeBjsby4drci0xjZ0cqdfK11GFZfzX8U=;
	b=DzZYnjKjxCiPytNnqSnkCYOsBLwoyuTaihkY00TKVIiE8DQ+4aEV+YYRzjc0Dlh8EqKh
	 pdjeKOV+L9GfnialZb2OajCeY8HpWrgxUnD7J/X3D1rMRWXhsuxcXufGJw3HVYybEBP5M
	 loedyiRpty+AQ6/9g83mLfVp1EOmHHQgkYDQ0j5ldaysyMp503GUgsIXEeK5EsD8NEnDj
	 8NtzgWbDhs0IFPSCmrmXTdRzDhEGDssuCdIgwdfavPEIrUaJQum4w8Op3OqC8fYr7PmKe
	 P9TAZQN/pk+Qc3Vy9+YQ5oiIotLiUTuRT7oEMZeghtxULuwV778kUsUS/3OvjllLXTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbcaDoeo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E678D606A335
	for <linux-csky@vger.kernel.org>; Wed,  9 Dec 2026 06:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bbcaDoeo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62481F00A1C
	for <linux-csky@vger.kernel.org>; Wed,  9 Dec 2026 06:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799406;
	bh=zDQvw3JQ7WBDeBjsby4drci0xjZ0cqdfK11GFZfzX8U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bbcaDoeoLFbvr+QAuPh/+IZ8OVQJ9HLMxFx0ZnQUBZO4fEyiyEBQyy/QQTidtqHjd
	 U4CXRqCXgb7G597n/9+hxT/5/1avM/BIQiCFMRHsKXzJMOCcLTWo3VUoBIgIcotFGn
	 EK7G6WPjcUMvMJgXXcVDmujeC+ZnIejZ+dxCFhL5f0oA50JtjaWNShC27UCja9BZ0I
	 8rFMetKNLwMUTlhvTHldC20l/7YiMWk3Mk7To5KL6HhBY3RPTjxOyL/Nt9OBPGzLIh
	 XH1MlMWyhHLZ746RaISc/W4zFeP2r9W7KNvweLYFymab5Ba+8YWidgB47+ophzPadM
	 q9FjNMACNu/iA==
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so329475f8f.2
        for <linux-csky@vger.kernel.org>; Tue, 08 Dec 2026 22:56:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGeYO6vF9dAlr3w9UtbqBU2kMRaah96EjTNduW+hI53zPCq6J4oMOrY+/ZTemhVyKMkwTidvZ04vYyz@vger.kernel.org
X-Gm-Message-State: AB4q+uE/HKLzI9x6ouUFwmxeCHUVkAvIjg/c8PUCTMMES164YTJtmpB2
	a0r8FOMME4ipIYu7Wo5nNeqXxJfwRPVBaeQU8SOQm57YdX0e3J4amQUqem20/nrKUtdCH039zuA
	dpsy5xS+i8xeKEOPbQvtcYzrS9PyQc44=
X-Received: by 2002:a5d:45c3:0:b0:4df:5f43:cdec with SMTP id
 ffacd0b85a97d-4e04888ddf9mr2356934f8f.55.1796799405112; Tue, 08 Dec 2026
 22:56:45 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org> <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio> <20261207201827.GA3027345-robh@kernel.org>
In-Reply-To: <20261207201827.GA3027345-robh@kernel.org>
From: Guo Ren <guoren@kernel.org>
Date: Wed, 9 Dec 2026 14:56:32 +0800
X-Gmail-Original-Message-ID: <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
X-Gm-Features: Aa3M54oVoCUMlh1sIkr4BSgZ87LrJL8CvXsTWlsNd69NvoWq0j00-fhZqWOA2-c
Message-ID: <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
Subject: Re: [PATCH 2/3] dt-bindings: interrupt-controller: Add
 csky,c900-aclint-sswi compatible
To: Rob Herring <robh@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Inochi Amaoto <inochiama@outlook.com>, Inochi Amaoto <inochiama@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, Chen Wang <chen.wang@linux.dev>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-csky@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rob and Drew,

Thanks for the review, and sorry for not explaining the rationale in
the commit message.

The proposed csky,c900-aclint-sswi compatible is intended to reflect
the vendor attribution for the XuanTie IP. XuanTie is the RISC-V
processor brand of C-SKY Microsystems Co., Ltd. C-SKY and T-Head are
now separate companies, and the XuanTie brand and C9xx processor IP
are under C-SKY. The relevant company information is available on the
XuanTie website [1] [2].

JEDEC JEP106AB also lists C-SKY Microsystems Co., Ltd. for
manufacturer ID 0x5b7. This is the basis for using the csky prefix.
See JEDEC JEP106AB [3].

The motivation is therefore vendor attribution; the patch does not
describe a hardware change. By marking thead,c900-aclint-sswi as
deprecated, I intended to prefer the C-SKY name for new device trees
while retaining support for existing DTBs.

References:
[1] https://www.xrvm.com/product/xuantie/C930
[2] https://www.xrvm.com/declaration
[3] https://www.jedec.org/standards-documents/docs/jep-106ab

Best Regards
  GUO Ren

On Tue, Dec 8, 2026 at 4:18=E2=80=AFAM Rob Herring <robh@kernel.org> wrote:
>
> On Sun, Nov 29, 2026 at 10:25:29PM -0800, Drew Fustini wrote:
> > On Sun, Nov 29, 2026 at 03:25:21AM +0000, GUO Ren (XuanTie) wrote:
> > > Add the "csky,c900-aclint-sswi" compatible for the XuanTie C9XX SSWI
> > > device. The "thead,c900-aclint-sswi" compatible is deprecated.
> >
> > The commit message does not say why the thead compatible is deprecated.
> > It seems a bit unusual to change the compatible that upstream dts is
> > already using.
>
> I am waiting for that answer. Generally changing compatibles is not
> acceptible.
>
> Rob
