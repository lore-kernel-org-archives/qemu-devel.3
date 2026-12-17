Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3DCA606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oW/bGUiY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMvAsfzq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0t7-0003MW-0s; Wed, 16 Dec 2026 21:06:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sq-0002z0-4V
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:19 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sm-00022j-4H
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:15 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNuctp1919658
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:content-type:date:from
 :in-reply-to:message-id:mime-version:references:subject:to; s=
 qcppdkim1; bh=vRrWzttMiZ4xflrLQRikAp27QeDxq6J/K7yqm7Lh+E8=; b=oW
 /bGUiYFEOUHvZcQ80lSQ+vaZux6+PM25O4v1MDTnKZBhCaswTTCHGdPwwbhJ6Mne
 U35Byra5KJFLUjVnCwR5JT9T4tV4WVVJrYTz9UWT3F48YIGGx46uAR4/j+tV38uW
 wT6PznPzSaPYQPzWIzYekPsQqI5WYr2ftsw0ZWeSEdVuoGYjgjwPy6gUfrVVK9ry
 M7wdCQhWMj8Al68Ead4CstzF6zxkelMJf7vly997xaxbXOHtLiL5kBJyFSXV9cTN
 +/3qnbTpS9uZsmhNpfPmPKZ/eRvcI2hzG2LH+2LXonN2iuPGt3Vr/y5kuGVtPh2s
 TqyHKud75gwBVeN34YFA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0ku0c-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:06:00 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-38a486ff73aso711782eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:06:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473159; x=1798077959; darn=nongnu.org;
 h=content-transfer-encoding:content-type:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=vRrWzttMiZ4xflrLQRikAp27QeDxq6J/K7yqm7Lh+E8=;
 b=bMvAsfzqkdTR71/eVctBJI7qal9ZRL6Pwj0Ws7SKd+XJH4PHMr0dGjpbjJZ0nNgEN7
 X/v6GFt2AxmuzuUjeOizo0QrAJSDLKEiHp/D1hf0D4JT+tWmWrySHzqRXFqsOAUWh6ai
 4/gsL+EyzMIghVNTbUrldnyZqI2cRb4ebz1m27tPzApZsBMAHecqEiML5Afsy5spSxy3
 dpGoSQqotGb/DamVVB2UX9aLeuhXSqDvj5Xp/+CAuD0qC6LZPJ1854K1pD9t9eRJ87WS
 3jCRPuQ1HvaqF5zLRXFerW/MAnGkYhq1VyAhK/zsSv1lTvJuCEq8uKLAYGD5cgZZ4PTG
 4buQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473159; x=1798077959;
 h=content-transfer-encoding:content-type:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vRrWzttMiZ4xflrLQRikAp27QeDxq6J/K7yqm7Lh+E8=;
 b=i5cNwyiLa2qZ1FJpqnUeepyDr/8rlOyvVkWV0ThyHwVQ/U02/HEi8ZAPMAnLQNkx07
 EXQUglUN6KFV7P0O0GBduV/ThS/F0QfQkOjAmMiXatnHA2xH1gV3KZut97Ff+3hQHJaH
 DTMqkNjLPkakcqSVGjvbXO8RmfdMVOhO7f2VZeio3GG7X/MHksRjWZJy8HU/jz6auaLd
 31Y0zSOy8S5HXpQDIWy6vQtPMO6quqLJzGS6NYI75mJqSmyfQhSBPd/zazF4seuxh9AF
 YCRUBlk4aCNL3Y9U58aZJORtQyv7WOuxhAjpE1jpfgLh6J1tNAML+rYpiOq6T0rSKMrr
 b+qg==
X-Gm-Message-State: AB4q+uHgTZXsc/n+nyvMlJ5niFl6iTOMxMGY1cqv00cRrur1VojhRnkI
 u35lxNlu28pJmXOmFSxjnIYQM4HKQepKsoxctXjSF+qYPtgQ1bBfN/7UY/040twqtznglead0Cs
 Ycw0kTNUvIkfGqb/eolm/CCf2GX/RrWTxS07rxe8/wTAbJh2hSEPepBtWFXtInYkerA==
X-Gm-Gg: AZFdTZcrRSZ2dN08lV/H8AAaAC5sl7jvVZKg7rMB/bpf5E9/9oVYAdwOIs1/dcwXeOq
 SbU0uesDPQeYSI4um39mQ5AcUcC5uYvLaC7eSEeGY7Yf8VWF4BewczQsohsGryQJ4AzQcOvpnWb
 b8m5ygKWoZ9PROBvfQlGeordRGQLZCPwTM0pZi0VlblLruDj9Yy04pR8s0FNxoeBOOaltHBqIr5
 WA1EwJZyoAcKQh+EQesPo4/RO/tSHt4L/NWZkEkdm19VWbbM5/pAX1zRBkyrootfjxhdfGkEWU6
 sYb/DvHRvcEbGs2Z5wPl/8FAyPOwExhOoT+aJ/KsV5f3TWokgFksgq9mv0aWxzl12Ubl+SdQbJk
 eqWvBOfZbapYzs7wMkiDfLUVP8ixIiQo0e9pJt9hfMRm8KP+5u8noPbwU5MrC5nI4jPYp5WiCl0
 LEHs/lM4HsAHNZzkLg0ckicR/QjPAiSydO
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id
 5a478bee46e88-38a72632852mr258740eec.28.1797473159217; 
 Wed, 16 Dec 2026 18:05:59 -0800 (PST)
X-Received: by 2002:a05:7301:5781:b0:38a:5166:88f5 with SMTP id
 5a478bee46e88-38a72632852mr258721eec.28.1797473158676; 
 Wed, 16 Dec 2026 18:05:58 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:57 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Laurent Vivier <laurent@vivier.eu>
Subject: [PULL 27/35] linux-user: let targets add notes to core dumps
Date: Wed, 16 Dec 2026 18:04:55 -0800
Message-Id: <20261217020503.579134-28-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-ORIG-GUID: mvVlVvExb5myHGfXJ1BbTdlg1iClQFNM
X-Proofpoint-GUID: mvVlVvExb5myHGfXJ1BbTdlg1iClQFNM
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b234388 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=20KFwNOVAAAA:8 a=QP29ThLKEn_V7VGjd4QA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfXw9sir6hTzxOS
 t3EvIH8QyAaBmo6XBPrJKngL2kLMV8urlvcgOGMG/v3cN/7lA4I85mANTFUtt0lz0IqnY+tZAng
 HlznPM/sCvaMRMfkMwGUCYMKVwO3w7Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX2aPW4Y3aNkCN
 eXyx1XXTrksdS/QuBP9xqWd2Q5T0XzhcTPODaoby7iW8Bju5bFqVavRctwG38hhkB+yelA1k85p
 CC3Vq1pKW/cMAmdX/ZjJbG5Vr6ThT9UqKvSKQKdhCpSUVAqh/SJS1rmVL1cX7gAn1/GLZzwMhVB
 ukRFSksvhFRKo2rVaP5b9BBiZA4S1Zule3zMnn6d72REl3urDDTMWtYoH0X/LCErKN8HtTuVzJa
 mgkgE+HqYVdq6h3aDUwaXvY+D7lYAzHcXvTS6NVf4VTjzvm8u9ZpSl+WPkMr2VUAzC3SwjnbC+w
 ucwS1Rafq86TjhQhodrQ3iReTXiYVlaVoPrsFdStPb6Eg/EfG/WAI9romfsT1t/Cg1wMPvXMlqy
 sUyPmFSXyxSAk+NIUJB9/qIlAgsPzlLixvN65agCAvuicD8Zv04wjOn7zTF6lUoOUWSzH2wndr1
 LgRJ5cym39vT68xpuew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170008
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGxpbnV4LXVzZXIgY29yZSB3cml0ZXIgb25seSBlbWl0cyBOVF9QUlNUQVRVUyBhbmQsIGZv
ciBzb21lIHRhcmdldHMsCk5UX0ZQUkVHU0VUIGZvciBlYWNoIHRocmVhZC4gIFRhcmdldHMgd2l0
aCBhZGRpdGlvbmFsIGFyY2hpdGVjdHVyYWwKc3RhdGUsIHN1Y2ggYXMgdmVjdG9yIGNvcHJvY2Vz
c29yIHJlZ2lzdGVycywgaGF2ZSBubyB3YXkgdG8gaW5jbHVkZSBpdC4KCkFkZCBhbiBvcHRpb25h
bCBIQVZFX0VMRl9DT1JFX0VYVFJBX05PVEVTIGhvb2suICBUaGlzIHdpbGwgYmUgbGV2ZXJhZ2Vk
IGJ5CmhleGFnb24gaW4gZm9sbG93aW5nIGNvbW1pdHMuCgpSZXZpZXdlZC1ieTogSGVsZ2UgRGVs
bGVyIDxkZWxsZXJAZ214LmRlPgpSZXZpZXdlZC1ieTogUGllcnJpY2sgQm91dmllciA8cGllcnJp
Y2suYm91dmllckBvc3MucXVhbGNvbW0uY29tPgpSZXZpZXdlZC1ieTogTWFyYy1BbmRyw6kgTHVy
ZWF1IDxtYXJjYW5kcmUubHVyZWF1QHJlZGhhdC5jb20+ClNpZ25lZC1vZmYtYnk6IEJyaWFuIENh
aW4gPGJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNvbT4KLS0tCiBsaW51eC11c2VyL2xvYWRlci5o
ICB8ICA5ICsrKysrKysrKwogbGludXgtdXNlci9lbGZsb2FkLmMgfCAxNCArKysrKysrKysrKysr
KwogMiBmaWxlcyBjaGFuZ2VkLCAyMyBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEvbGludXgt
dXNlci9sb2FkZXIuaCBiL2xpbnV4LXVzZXIvbG9hZGVyLmgKaW5kZXggNWRkZDE0MDI3NmMuLmM5
MzVkMjdkMGE1IDEwMDY0NAotLS0gYS9saW51eC11c2VyL2xvYWRlci5oCisrKyBiL2xpbnV4LXVz
ZXIvbG9hZGVyLmgKQEAgLTExMiw2ICsxMTIsMTUgQEAgdm9pZCBlbGZfY29yZV9jb3B5X3JlZ3Mo
c3RydWN0IHRhcmdldF9lbGZfZ3JlZ3NldF90ICosIGNvbnN0IENQVUFyY2hTdGF0ZSAqKTsKIC8q
IE9ubHkgZGVmaW5lZCBieSBhIHRhcmdldCB3aG9zZSB0YXJnZXRfZWxmLmggc2V0cyBIQVZFX0VM
Rl9DT1JFX0ZQUkVHUy4gKi8KIHN0cnVjdCB0YXJnZXRfZWxmX2ZwcmVnc2V0X3Q7CiB2b2lkIGVs
Zl9jb3JlX2NvcHlfZnByZWdzKHN0cnVjdCB0YXJnZXRfZWxmX2ZwcmVnc2V0X3QgKiwgY29uc3Qg
Q1BVQXJjaFN0YXRlICopOworLyoKKyAqIE9ubHkgZGVmaW5lZCBieSBhIHRhcmdldCB3aG9zZSB0
YXJnZXRfZWxmLmggc2V0cyBIQVZFX0VMRl9DT1JFX0VYVFJBX05PVEVTLgorICogVGhlIG5vdGVz
IGZvbGxvdyB0aGUgdGhyZWFkJ3MgTlRfUFJTVEFUVVMgKGFuZCBOVF9GUFJFR1NFVCkgbm90ZS4K
KyAqIGVsZl9jb3JlX2V4dHJhX25vdGVzX3NpemUoKSByZXR1cm5zIHRoZSBzaXplIGluIGJ5dGVz
IG9mIHRoZSBjb21wbGV0ZSwKKyAqIDQtYnl0ZSBhbGlnbmVkIEVMRiBub3RlcyB0aGF0IGVsZl9j
b3JlX2ZpbGxfZXh0cmFfbm90ZXMoKSBzdG9yZXMgaW4gdGhlCisgKiBidWZmZXIgZm9yIHRoZSBz
YW1lIENQVS4KKyAqLworc2l6ZV90IGVsZl9jb3JlX2V4dHJhX25vdGVzX3NpemUoY29uc3QgQ1BV
QXJjaFN0YXRlICopOwordm9pZCBlbGZfY29yZV9maWxsX2V4dHJhX25vdGVzKHZvaWQgKmJ1Ziwg
Y29uc3QgQ1BVQXJjaFN0YXRlICopOwogCiB0eXBlZGVmIHN0cnVjdCB7CiAgICAgY29uc3QgdWlu
dDhfdCAqaW1hZ2U7CmRpZmYgLS1naXQgYS9saW51eC11c2VyL2VsZmxvYWQuYyBiL2xpbnV4LXVz
ZXIvZWxmbG9hZC5jCmluZGV4IGMxODhmYTAzYzMxLi45M2JiOGIwYmI4OCAxMDA2NDQKLS0tIGEv
bGludXgtdXNlci9lbGZsb2FkLmMKKysrIGIvbGludXgtdXNlci9lbGZsb2FkLmMKQEAgLTE3MTcs
NiArMTcxNywxMSBAQCBpbnQgbG9hZF9lbGZfYmluYXJ5KHN0cnVjdCBsaW51eF9iaW5wcm0gKmJw
cm0sIHN0cnVjdCBpbWFnZV9pbmZvICppbmZvKQogICogICAgIGVudiAtIGNvcHkgcmVnaXN0ZXJz
IGZyb20gaGVyZQogICoKICAqIEV4YW1wbGUgZm9yIEFSTSB0YXJnZXQgaXMgcHJvdmlkZWQgaW4g
dGhpcyBmaWxlLgorICoKKyAqIEEgdGFyZ2V0IHRoYXQgaGFzIG1vcmUgcGVyLXRocmVhZCBzdGF0
ZSB3b3J0aCBkdW1waW5nIGNhbiBhbHNvIGRlZmluZQorICogSEFWRV9FTEZfQ09SRV9FWFRSQV9O
T1RFUyBhbmQgaW1wbGVtZW50IGVsZl9jb3JlX2V4dHJhX25vdGVzX3NpemUoKSBhbmQKKyAqIGVs
Zl9jb3JlX2ZpbGxfZXh0cmFfbm90ZXMoKSwgdG8gYWRkIG5vdGVzIG9mIGl0cyBvd24gYWZ0ZXIg
ZWFjaCB0aHJlYWQncworICogTlRfUFJTVEFUVVMgbm90ZS4KICAqLwogCiBzdHJ1Y3QgdGFyZ2V0
X2VsZl9zaWdpbmZvIHsKQEAgLTIxODMsNiArMjE4OCwxMSBAQCBzdGF0aWMgaW50IGVsZl9jb3Jl
X2R1bXAoaW50IHNpZ25yLCBjb25zdCBDUFVBcmNoU3RhdGUgKmVudikKICAgICBvZmZzZXQgKz0g
c2l6ZV9ub3RlKCJDT1JFIiwgc2l6ZW9mKHN0cnVjdCB0YXJnZXRfZWxmX3Byc3RhdHVzKSkgKiBj
cHVzOwogI2lmZGVmIEhBVkVfRUxGX0NPUkVfRlBSRUdTCiAgICAgb2Zmc2V0ICs9IHNpemVfbm90
ZSgiQ09SRSIsIHNpemVvZih0YXJnZXRfZWxmX2ZwcmVnc2V0X3QpKSAqIGNwdXM7CisjZW5kaWYK
KyNpZmRlZiBIQVZFX0VMRl9DT1JFX0VYVFJBX05PVEVTCisgICAgQ1BVX0ZPUkVBQ0goY3B1X2l0
ZXIpIHsKKyAgICAgICAgb2Zmc2V0ICs9IGVsZl9jb3JlX2V4dHJhX25vdGVzX3NpemUoY3B1X2Vu
dihjcHVfaXRlcikpOworICAgIH0KICNlbmRpZgogICAgIG5vdGVfc2l6ZSA9IG9mZnNldCAtIG5v
dGVfb2Zmc2V0OwogICAgIGRhdGFfb2Zmc2V0ID0gVEFSR0VUX1BBR0VfQUxJR04ob2Zmc2V0KTsK
QEAgLTIyNDUsNiArMjI1NSwxMCBAQCBzdGF0aWMgaW50IGVsZl9jb3JlX2R1bXAoaW50IHNpZ25y
LCBjb25zdCBDUFVBcmNoU3RhdGUgKmVudikKICAgICAgICAgICAgIGRwdHIgPSBmaWxsX25vdGUo
JmhwdHIsIE5UX0ZQUkVHU0VULCAiQ09SRSIsCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IHNpemVvZih0YXJnZXRfZWxmX2ZwcmVnc2V0X3QpKTsKICAgICAgICAgICAgIGZpbGxfZnByZWdz
ZXRfbm90ZShkcHRyLCBjcHVfaXRlcik7CisjZW5kaWYKKyNpZmRlZiBIQVZFX0VMRl9DT1JFX0VY
VFJBX05PVEVTCisgICAgICAgICAgICBlbGZfY29yZV9maWxsX2V4dHJhX25vdGVzKGhwdHIsIGNw
dV9lbnYoY3B1X2l0ZXIpKTsKKyAgICAgICAgICAgIGhwdHIgKz0gZWxmX2NvcmVfZXh0cmFfbm90
ZXNfc2l6ZShjcHVfZW52KGNwdV9pdGVyKSk7CiAjZW5kaWYKICAgICAgICAgfQogCi0tIAoyLjM0
LjEKCg==

