Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274109;
	b=R+V4hIE8/lxvEuxO+1kLh1hle7axOKwLhdXUys/zw6RYgnNhpQWK1Sk/1hmea3LFKYb+
	 DfYsR6xjygOPEEGx1U7QzKAe0E0IGSh0BXacJ9zjMkr1txME2ex3lE1PtP1s3N0Y6KfSY
	 HShEtugcg5AeIOqJU92c/ZCQH9fRli3Cx2+V5+lx7vHxlk9DEyocZB71kZdPhImDq1cel
	 KO0D13bpQI/McXHjEFTkYLD4fDf4ueT4Os0TiOS2DH/3jSTe9pEI5E1m6ESIZqx3uKp3B
	 xwr/zfH4pm1qYaxFvqozWzga3yaksdgLv6lZILMDlROX2mKmIfGmZcLU/9A9U53KaOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274109;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	b=ARNJyBXiTLYCbCWd6lCPfbnbbDMbkzxeGmmXFDw/rY07pP2K0uVvcwIfIy3XKNaTnIjx
	 R70ITAVTqZ1jVzxLpxtT9dVkzvU9/yofNSOtc/k9Nc5pJnVkuuGaL1tXlptbNJAfJojLw
	 u8rZYPxMnwR7efsoeFPEzsaMUreYtg2oEIYZRF+0j0jCSTHgvo5HeNCN6FBweZ5uem+ZB
	 4h7Ilm2cgG+znvIWLtUQKT0vH2jnKRIKYlfReYetuSVYiDdUsS6nNBG1/766vT5W+e+dX
	 CemxZJTMRnAana63CsAh6IzNd2y49SsOSocQI8Y3cCBb0PevuVXOr4uCVQfW27xvXYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1097C606A33A
	for <linux-csky@vger.kernel.org>; Mon, 14 Dec 2026 18:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCjU9r9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9FA51F01565
	for <linux-csky@vger.kernel.org>; Mon, 14 Dec 2026 18:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274109;
	bh=D5S/UeaOWwdAJeC3+Ib1QHXQ92ugkIZdM6m+WU9NnDM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CCjU9r9HWUlgoAcWQWBQkY6dc2qsaCODsDOngI57kllvo/dZ7Rcbd6uaNo45Ootjx
	 oEqnmKOeQ0k4uq8sWGBjlRX5RgQzxTgMxcnnj/+6fLzIhIGOjsadKHoIusfD9qk5LD
	 6vlNfCZBcESWxV5YDqwrnVQ99KyYBTp/bO7W4a/1q2h17ZcyH/0be3W+dPSyHfK1UP
	 bIyVocxdAJW+COskXB6DlEGFbdSnb+S+1tk6Y1DP9DwQZ1+KxWsmw3vzSTNjyw9Dh0
	 5etPWKsA9yi3oNkU/N0RpZf8X4b+4fOjfCye47Nm/H2aqjn5UZdT0ArRw0Q2j6YVyZ
	 rogpsybvGhq3Q==
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94958650b09so353937885a.1
        for <linux-csky@vger.kernel.org>; Mon, 14 Dec 2026 10:48:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH8Y2Mj2ZlL8SuezEGWAmDVlXmH1julCPg9J6ohUOTNLD/u+WraXjPdSXwMhwNuVy+i75rw4W003AiB@vger.kernel.org
X-Gm-Message-State: APuU4Z/ldXBPHXfg61FflpFIJRJXpOCdOlcRdjhPmK99MqIsebNYrkRF
	u84AbLvkdO4+7DhEnVnps0z0ab8qLXDVbPHG1U2xneFGQ3ahuu/1zeP9dvFK+CYa2gAgo4GEr4o
	TvDEvr2h8iVRkCN+ZwJmb/2a7Hg/wpKU=
X-Received: by 2002:a05:620a:470d:b0:944:dbd:8253 with SMTP id
 af79cd13be357-94afdeb2f9dmr1534340785a.59.1797274107442; Mon, 14 Dec 2026
 10:48:27 -0800 (PST)
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
In-Reply-To: <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 10:48:15 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
X-Gm-Features: Aa3M54ox9IkJoEbD2MuokoXFheEUfWjK0Ri2gVGrjvuR0lQMuXEWo_VUAoc42pM
Message-ID: <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, rostedt@goodmis.org
Cc: mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, 
	david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> Hi Masami,
>
> Could you please review this version?
>
> Hi Steven,
>
> How should we proceed from here? We are already at 7.4-rc6. Shall
> we add this to linux-next soon?

Hi Steven and Masami,

Could you please share your thoughts on the plan for this work? If we
decide to delay the set, maybe we should land some of these
s/inline/__always_inline/ changes soon?

Thanks,
Song
