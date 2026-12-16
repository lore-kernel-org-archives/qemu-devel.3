Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EF1B606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 03:05:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MQC8Nma6;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DMPz20HJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdfJl-0006qq-HZ; Tue, 15 Dec 2026 22:04:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xdfJg-0006qN-4O
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 22:04:32 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anisinha@redhat.com>)
 id 1xdfJe-00040C-He
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 22:04:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797390267;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=TzpzT5I0jJdHNPpj0LD7NV3BsvyOMola8dKblCQgoEY=;
 b=MQC8Nma6igaYLdYX1WS5nF9SaI56YfFirk+yG132Ga9n5auN4hBKzcslSjzEV2u1dgu3xy
 ilS/OK/hjqYv3blziTZT4TQHhxduucoljAcBHoJKGSM/2RmfCZpOaqHE3OheVyzQUrfdYI
 Si35UrTBRWq4ek3FfC04ulyhaKPKn5E=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-fx6RiXAHPLaKxrQh4guDCg-1; Wed, 16 Dec 2026 03:04:25 +0000
X-MC-Unique: fx6RiXAHPLaKxrQh4guDCg-1
X-Mimecast-MFC-AGG-ID: fx6RiXAHPLaKxrQh4guDCg_1797390264
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b574438300so1892530a91.3
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 19:04:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797390264; x=1797995064; darn=nongnu.org;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TzpzT5I0jJdHNPpj0LD7NV3BsvyOMola8dKblCQgoEY=;
 b=DMPz20HJDTl+0ZGR1PFNQBsEc1KjhNLcadcNz+PNwd+gPAoaHUSIYPCsC8J16/s8GQ
 Hn6JgPvuyyZJVmUZXmAzeAcq7NsRd2COF81N2lhQFcJEtub8ZWxGvpQ69sb0MU+VuzrF
 74pR2dSJaFnAXbcQxsATc3MkPtYN6pWF7FSqYcqeFE/BKTmXhtIVgxo1q/WHtJbJ4wzV
 JIgW04MxFX3bNBZeK2RCbZ3bpHge9+KrnUQswUxDUd3DTNw0lW1F4gUU1HF9UfsG/9RK
 KOQtA08rOFKOAqpTw3ReTkM4QT2hekcP/4lWcTqslaRqTQ7syCCDIhBVMP5NsJUm1Lew
 NRFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797390264; x=1797995064;
 h=to:references:message-id:content-transfer-encoding:cc:date
 :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TzpzT5I0jJdHNPpj0LD7NV3BsvyOMola8dKblCQgoEY=;
 b=12rygTIIWpMktglDqKgP5C7KkRprd2FvuOjde6KQIxEUc/0XcEMLO3cDlxKw8TyIBG
 gn5LpIbXpVcQbvzvBWb2Q3WfLdSrMNGOMvraVGfuSgDkZXj/erfmBru+jBVlfXGW7Ahx
 LFT4WIe2YrH/IolbBupd3N6ODypxXLzPTQuexIF9G2BuJMwnxfh4bMw1JtAyWL7XaOAY
 crkTiJ40984kIXJqtS/HQqi5IgxM5/ubFNB0YgSno7ymlySH+lPjBrl6vzgCu0FmKtk9
 KUBrYZm0go0TgW0a6/b0vAiLzkX3Hr+gft0of+mkLfUyRBH1KWHREN+oBtsmKItf4kL2
 FGuw==
X-Forwarded-Encrypted: i=1;
 AL+hErH6LCysd2VfIbz68jTHnLBZumxdESW79+wEyUKzaCqHVvRZ3IPx7d3Lb3X8qps/uns7id6fJTDgxh1k@nongnu.org
X-Gm-Message-State: AB4q+uFQIcnMY5U6Xoqi34MXm2AzIX8QToHHWoHoODJJ7bIcxeLA+ENo
 0oT+q6Y/ZdFH7NdnEaZza8hxxaovGBnpTkZelnBN2XycXDBYGy2C7/cNTluJ01Ic+swI8y2lpLc
 ds3kMxu3BxY+OX3vj0lZThNypnipGLJnkENKvjFVw8LGevqtUUurG6hvo
X-Gm-Gg: AZFdTZdEARgeG94Akm9n7fPpoJWjMpj6l2j+6xWqalJTHou+q4/aXrNcBZibRSup8X+
 M6/4qF34Mr13g6hFu2OT2qA01dEG9HB20Fhe4PzwMb5OCt8i0LaOvxXNJSGipULka0QQxLy15q7
 173teHYACBUVp22dz2Vj7ZQQnLslaCI9qqwKxLFkr7m25L2ZxwcNaT8cxIXijzcJ19CDnlCRInC
 C4zvgTiGEkCl3XH8qWgwsjHgw23ZChPsBj9wlq24hkIgH2N0u0efnFb99lbEiiWDGdhUZq5pqCs
 rJO2MdWWE4AKWTafHWO+oPqjZfPj1zuZDeU4liKlTa/iT4ljZHwP+Jz97HWbhy4DqsgIliekYfG
 90peR9NeJahGOkiRO59UEgPq4ucY56rJpBh5oFAh/h9DUnsbtv3JjzDCE4xL+uVa+BGm6W3isWi
 V8z4n4fVp7b2tZB1cCju8WD7hrOUGUyi5BFz9j
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id
 98e67ed59e1d1-3b94602e684mr1376944a91.18.1797390263768; 
 Tue, 15 Dec 2026 19:04:23 -0800 (PST)
X-Received: by 2002:a17:90b:2544:b0:3b3:b417:607d with SMTP id
 98e67ed59e1d1-3b94602e684mr1376917a91.18.1797390263256; 
 Tue, 15 Dec 2026 19:04:23 -0800 (PST)
Received: from smtpclient.apple ([106.219.132.68])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b934b95ed7sm7132926a91.6.2026.12.15.19.04.20
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Tue, 15 Dec 2026 19:04:22 -0800 (PST)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.4\))
Subject: Re: [PATCH v2] i386/sev: Fix AP launch measurement across
 confidential reset
From: Ani Sinha <anisinha@redhat.com>
In-Reply-To: <ayES3IJ9X3nnXGtn@nucbdw.ghoffman.csb.home.kraxel.org>
Date: Wed, 16 Dec 2026 08:34:07 +0530
Cc: Michael Roth <michael.roth@amd.com>, qemu-devel <qemu-devel@nongnu.org>,
 qemu-stable@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>, Zhao Liu <zhao1.liu@intel.com>,
 kvm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <073874D7-AD20-4F9B-A685-AD35F041C087@redhat.com>
References: <20261208184129.24960-2-michael.roth@amd.com>
 <18FD7FAC-AC26-4118-AA2E-AE32B7DA96CA@redhat.com>
 <3s5i27z5pr2loimoesm4lsujb3wpcezl263gb64lcilg7zey4q@4vlaze3qrqqf>
 <73E70792-63F3-494D-A41C-F7F453DB92D6@redhat.com>
 <a374aurlqqfuek575f2xdymkqlokdknazef3inl4gdo5qb4w3z@vkhnqaw2biyq>
 <b6bc16ba-efff-354f-544b-3b5df9cbc0a3@redhat.com>
 <ayES3IJ9X3nnXGtn@nucbdw.ghoffman.csb.home.kraxel.org>
To: Gerd Hoffmann <kraxel@redhat.com>
X-Mailer: Apple Mail (2.3864.700.51.1.4)
Received-SPF: pass client-ip=170.10.133.124; envelope-from=anisinha@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -42
X-Spam_score: -4.3
X-Spam_bar: ----
X-Spam_report: (-4.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.523,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 15 Dec 2026, at 3:47=E2=80=AFPM, Gerd Hoffmann <kraxel@redhat.com> =
wrote:
>=20
>  Hi,
>=20
>> I have tested the above for TDX. It does not break guest init or =
reset.
>> I have also asked Gerd to test this for his test case with IGVM and =
check
>> if it still fixed the issue he reported to me. I think we will.
>=20
> Yes, it does.
>=20
> Tested-by: Gerd Hoffmann <kraxel@redhat.com>
>=20
>> We should test that for TDX both with IGVM and without, the above =
patch
>> would fix everything and we can drop the patch I sent earlier. If it =
does,
>> it should simplify everything.
>=20
> TDX does not allow to set the initial CPU state, so it should be
> completely unaffected by all this.

Makes sense and looking at the code, it also agrees with this.=

