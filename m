Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892560;
	b=GuQsSAzI71NplehPIk5sK+KNb/mOtTOCf/IX5AOmt84VccfkJnuZP59AGzcRzWwARrH1
	 4yaBQJYtJvAgoYk4efaUBfQOnPsp+JOAuHlqrD8CG6u0CxeN2LAdsEQmTMOyx+lHAj2/M
	 9yLs4CPloaKrrEwZEVp52Kh2+GYau8/5E+wJ23B+3ObBRHRklHNJ7I1kWsCOFk+sh70mj
	 2+gjQ0qUB0tl0hYvJ4dV2WNhS9iwCP9G6XumUpZNHKbYMsHuzc5KL16NMGXIHah+aJxFd
	 EAGMsVNL010yWgKF0DFwnHxwudAMN7/EIHfWT/al/G4DZqe1aQzfbfN9Pw255BJZ8ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892560;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=jjx9WkmOsO5psRXQ4B5TLGf2Iqqo4PrA1O8HrSLyWhZ8E+kvi2AB3eOqNvcaf1UjCZ7y
	 uGIVZaMmZ+FMwSDQ9sz2MyrrDsGPd7i+FU3mJ8pbpB9PK5n8DmDCMDzhhUXx3AnuVWzjX
	 bjxct+T6fk17rEcL6YToBKILxMOV5PcSg7BiizsQxJCpnhtcmMu/K0lxjhhvy7ff7hX5X
	 Pt5rhgfdoCHnzJIlvLNU9B5wufsFL85BUfh0qHxxAKOZNJhvmIBe2gUPh17JpVq0c0Nt7
	 PKcIeXVBC92oiZX9JGefytxwBaNVDath1Gf7zG9n/Nat5UUZ1Ix6A4/9yTpZWtY7b3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=qzTxhyD4;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=QdNsOwu2;
	arc=none smtp.remote-ip=23.251.234.2
Received: from e234-2.smtp-out.ap-northeast-1.amazonses.com (e234-2.smtp-out.ap-northeast-1.amazonses.com [23.251.234.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B65B606A32E
	for <linux-csky@vger.kernel.org>; Thu, 10 Dec 2026 08:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B65B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=qzTxhyD4;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=QdNsOwu2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796892559;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=qzTxhyD4Tp2RqQO7XdbujC/73P3ez95jSpqjCdZJzOhTUtoIHQqBpxmCIAbYetuM
	NWKvRTA95SVx7vBL67XE5uvfPZc1tnAbMt1vpGfFh0P9neE6EnugHUn9lmlMYn76Iaq
	sE5aiVC8MLtLYIRO3Qtlpvg0K15M3QMUCpXiax994D1pyb6xy89++n/t1Var7wOufqC
	MZ7vppASnLsRxihsatEJ1MPKwrtDBoD2i6dZjuyrpyJV6UqbMzzifo2PRe5/YDPc/q0
	4nFta+bprOKXKw0rChCXccD0XwUxLhrPGkSlJaPOjrywsQ6u3/2hsVr4hhb3tkd8rAv
	fQCmTKpS0A==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796892559;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=9T/VbXy9/x8+jJJDz+sJ2RjP8zIMoqsPbX2Gn3Abm1o=;
	b=QdNsOwu2pkrJR8BVLWGD90bA2aweWz48RFvVNtTCX5jV+lFn1YRbqcTB2VW1v2b5
	FLIOsuIHV7alW3iWlnAhn8wDdVV9LxEP+N0I3MQSeNQASBj1nRcHGL2HSQbk2Drrl3+
	cFuuA5Yd5RqawDEwK8uvumm1eZuVCceebXIRLS+w=
From: Customer Care <care@chinamailservice.com>
To: linux-csky@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8C?=
X-Mailing-List: linux-csky@vger.kernel.org
List-Id: <linux-csky.vger.kernel.org>
List-Post: <mailto:linux-csky@vger.kernel.org>
List-Help: <mailto:linux-csky+help@vger.kernel.org>
List-Subscribe: <mailto:linux-csky+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-csky+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-csky+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f24867b-367ceaec-d5d9-402a-be9f-4da4eac49dbf-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:49:18 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.2

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8B=E2=80=8B
