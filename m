Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838477;
	b=wNVhBVb9W8rHaJvuOswzkEGC1FMqFX3yWnCOqpS07bjd1o+DB5Qnjhcp6ofKURpRnfsP
	 4ultEMD+ZBF0+bsZaJU2AM5+vPB1FvtCB7DNhledJGowLLOfMRVJhj8YGC37uEE/hoklt
	 wfoW+Nkkdx4+0wP/ZuxBE1qXhxTKp8gyXhF+calwMOq86zkYQyEJYT/GwIfMlqoi6WUsd
	 HmHDCQiVfFqle3ZnEqZ5Q1U/9mBuvUrh9RhYoqI+gjJKNEBhYJTb7Wiw0eg4pLSan1dVT
	 rePU1RMBmQvQmRDwdZukuDjsTwgGQCEvafaHbdfpWeZLqVHApOMhQ9H9FQbmBh2gAyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838477;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i2m+uUW+9i/xRZDusg16LZ0KXeHI7P15bmY8X468LPo=;
	b=HEYzAYVRkH2Jc544ieQUdaNi/VO6jmPIxfsvXZ56stBhNFRoqOfpVZqL7Ukw0faTGAnq
	 MhpXRSqZ1IesujhwaUAo3jicConieaTv++MRTdFF/VwwOlI75cue/orf+DLpktqlt5eVc
	 z//K/zhQ2i7Ekwy6SMpvxvUGyoBqptFUMnJrLmLvM/RBZocHujRCVtCW1nI/HeTUo4MMc
	 58nuehK6lqIA4MtG4LNv7l+wSKOpA7pRTtLCI9Rn2KTvmZSI4qIc7WWcLKsQj2InbBf97
	 pXKCQClxoyrj4mLM0l9jLBzCR9P5YuOdcqw5BLPrueINVYG68I54GwZI8hFrEUw3hMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFN8YxTg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A7A606A31D;
	Wed,  9 Dec 2026 17:47:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HFN8YxTg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 939471F00936;
	Wed,  9 Dec 2026 17:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838477;
	bh=i2m+uUW+9i/xRZDusg16LZ0KXeHI7P15bmY8X468LPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HFN8YxTgtLH0FJUaVULmLrHiZHnfRg8et8xNOxZS+lMobaPWoU2TSs1I0nlFvu8Bg
	 LdPSj8LfEUOUh0/ehmRQjJdYL+NSiNQ9imCfAMYg6KkA+HJ2gZUjPWCz+NRgEUAeKr
	 BNuHb0fuxWSbDkWUh/8huAj08yfGdDH0JofeQVoXwwYQVBgRlIE6P/N8QIKImytXQ0
	 cuYEuu1DI4U4JkthNJGhkFleHsTd9Y7Ii8Y3va61p966ZArQw6QP9uWsfUnIlYtYHF
	 b1bL/+yuYj2v4vVPgHZBwWieY/7Bw5ZT3Nz30BCMmpUmBLlW3iboIbnOCE54ClzX/w
	 MyTHH5f56lrcg==
Date: Wed, 9 Dec 2026 17:47:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Guo Ren <guoren@kernel.org>, Drew Fustini <fustini@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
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
Message-ID: <20261209-confound-outpost-bda8ab76b73c@spud>
References: <20261129-sswi-v1-0-003d9b8b9588@kernel.org>
 <20261129-sswi-v1-2-003d9b8b9588@kernel.org>
 <aw0W2Zi9XcDYZ4MP@thelio>
 <20261207201827.GA3027345-robh@kernel.org>
 <CAJF2gTSGT=2aZssJRr2FGZHdo9ewGd6AYxjLDFkdpMBUk_3RLA@mail.gmail.com>
 <20261209171009.GB2241606-robh@kernel.org>
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="n3MKVaAPtotbkk/b"
Content-Disposition: inline
In-Reply-To: <20261209171009.GB2241606-robh@kernel.org>

--n3MKVaAPtotbkk/b
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 09, 2026 at 11:10:09AM -0600, Rob Herring wrote:
> On Wed, Dec 09, 2026 at 02:56:32PM +0800, Guo Ren wrote:
> > Hi Rob and Drew,
> >=20
> > Thanks for the review, and sorry for not explaining the rationale in
> > the commit message.
> >=20
> > The proposed csky,c900-aclint-sswi compatible is intended to reflect
> > the vendor attribution for the XuanTie IP. XuanTie is the RISC-V
> > processor brand of C-SKY Microsystems Co., Ltd. C-SKY and T-Head are
> > now separate companies, and the XuanTie brand and C9xx processor IP
> > are under C-SKY. The relevant company information is available on the
> > XuanTie website [1] [2].
>=20
> We generally try to avoid brands being a vendor prefix.
>=20
> > JEDEC JEP106AB also lists C-SKY Microsystems Co., Ltd. for
> > manufacturer ID 0x5b7. This is the basis for using the csky prefix.
> > See JEDEC JEP106AB [3].
> >=20
> > The motivation is therefore vendor attribution; the patch does not
> > describe a hardware change. By marking thead,c900-aclint-sswi as
> > deprecated, I intended to prefer the C-SKY name for new device trees
> > while retaining support for existing DTBs.
>=20
> If we tried to track *current* companies (and marketing part=20
> names/numbers), it would be a mess. So we don't. You are stuck with the=
=20
> existing names. The names are nothing more than a GUID. Don't read more=
=20
> meaning into them.

I think this has come up at least once already, and the same thing was
said then. Please actually heed the feedback this time.

>=20
> For new stuff, go ahead and use the current marketing names (or not).=20

--n3MKVaAPtotbkk/b
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmURwAKCRB4tDGHoIJi
0osHAQDrlFSos7ShInEnkzgr65Ac8JAn4yb9vZhRE12ZXP548QD/cVUV96cgSbE1
H/IKixBxk1QZR8ulxlFsylpqhCx1mA4=
=5W6f
-----END PGP SIGNATURE-----

--n3MKVaAPtotbkk/b--
