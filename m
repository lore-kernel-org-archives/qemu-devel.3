Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A811A606A329
	for <qemu-devel@archiver.kernel.org>; Sun, 29 Nov 2026 17:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9FpFYHE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LyakGN5H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xXiVA-00077f-HK; Sun, 29 Nov 2026 12:15:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xXiUm-00074a-5h
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:15:28 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xXiUj-0004JF-1y
 for qemu-devel@nongnu.org; Sun, 29 Nov 2026 12:15:23 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6ATAMl043689223
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 17:15:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 e2oOpjIR/volTF3ijNmt/u7efTWHN/46JPiG3ZB3Fmk=; b=C9FpFYHE3SIX7zeJ
 WUynjpbGJZqbkIjTl6GQHb7vOoDKFOQUfHBcaZTeanmVfbXubPRfhuFtC8XXzQip
 2F9xMJSBm26FKs+Tap8jJimhE166YcC9M9JZPXvOiklPPwPZSMawJ607U9kTMui3
 QGjugKr/m2o5X1cSRqLQHW5CiHVwXtkRpFmLt+Ob2b5wUYSkT3AgjdmTg+bmKKlT
 a77oVXntkE69m9euwLfPfDh1mC/wxUm8FOOorJeX0SRFcSLiHctGz6c/NdCnOQCX
 kbigbW0mkx+sD87EAXAZuJgqmbbfqQWBbAmOq+GLYAc61leaaquBpWxKuUWuuenp
 SYimow==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7q1u3dy7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 17:15:18 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso11605021eec.1
 for <qemu-devel@nongnu.org>; Sun, 29 Nov 2026 09:15:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1795972517; x=1796577317; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=e2oOpjIR/volTF3ijNmt/u7efTWHN/46JPiG3ZB3Fmk=;
 b=LyakGN5H2kfpkb5yAFIUA0Ea/iqmlRHYm59y6evhVvzzLue6RheygrYYRwS+kA3MDh
 mvMgELqtCOU0qkX1qDQG5V0+3v2UUGCO8ZxVLUg64MdMi6YMbKoWahOn/pi8DNCG/uTH
 9H3hDu/tXimn5J8FJ+SNkQTNHJoqlc/twMrVh8h9LV5ZCcEldH3j5jg8tcYmmpbOnCHH
 boiTJNubfqFmfJsMqUjR+FUBzdi0r8N+e3cYYLmH4B93jmsYEALuILirJG62Zxp6zROW
 HlPwUCWb/XLdOfT1Guyt89BLaYtbBSzIgrmbBFwh8NKw+qcer0foxmXDK695PNLKLLzF
 32qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795972517; x=1796577317;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e2oOpjIR/volTF3ijNmt/u7efTWHN/46JPiG3ZB3Fmk=;
 b=u1xw5l+ZdIrNN9SSN6729Q99u5vGcgMzkONnIQlZZ8KovyIV4/c40OmQx5gH6/jz+7
 LNenpVhFgQjim/L4nvOINikENBgbhJz4i50O0SV2pkY1yW0Xq9xXcdGf4beDEnWn2utr
 D469YotQc7npm+giMmlffpPIsWUCQmnaDDT3/LKdPMfVMMmuDewRYxr2pti+ROZWPFWp
 fzdu2b+MiZS4Q/kq9Hw2dHnDVARRXim3xteq2mQqNg78i3glSHIo5dXv0A4CS7BjvQzo
 hIHR5VaYQXroNFw+28jBVZU+A50gixsoiCjp+3VlzQh1GWhQ8tqJBI+elsksaaFxhLBM
 yVpA==
X-Gm-Message-State: APuU4Z8vC5y/PiIaSxdzbaQ3Fw10mEaVewvSfNYP9q76lZkDpq0FHK3O
 xy+ZDlx4WIJdUedWy219FECSu7O2GOkboZI2PAMh5rUzIjt+WD4kaTkvrh1zPyMGVlJC3TBW6UF
 PCRva/GJCl5C/0r2jvEdFpeifVQYz2k/TEZZGBnUBmAh+QLbwcQt65wm1GrDXUMKlmw==
X-Gm-Gg: AZFdTZfs75z4hoPWcLJ5q8S9SuuzieuMUuPLrD5FQ6jBUvaU7mBvB/Iz4xLHsY7tRUp
 oXq/9YCuZDYLUVx5I40Nd5gY4dBsJKrgZJDqAb0JZE1sdLAU6dNH0XNa+jmfeCIgvpOCdr7uQCZ
 2ylE8IxBm9cCpl1knVUYqNu9OhVOdsBHWAvwfYL3Hdd/vbLaaPeDcPtjJYSxsk3Qvey69DUOpff
 JKh7tM3tZ9rEuVYbACgnkCbDSBqoWjXyfVbjp5gvhFXpsrbNLDb/T2lVpzc7ecKguvymeyehuzY
 HzERbVDHCT1qwg+JQxPTKQSdRto2kwvCAcnZHXYPeclhy7WSiuiJqdoroRY6dPMXuXwjuyqj++P
 ACNDw1Uqu6Abn1m25FFR0Er+Lx9hqFwEmgi51tYflxJDdKQBUdm8bM63DqJemVsbr8T+WQvJtEd
 TnIC27bvWhsVIOp9l7USchZg==
X-Received: by 2002:a05:7300:bf10:b0:376:b957:bfb with SMTP id
 5a478bee46e88-3856f7563b1mr37326406eec.17.1795972516971; 
 Sun, 29 Nov 2026 09:15:16 -0800 (PST)
X-Received: by 2002:a05:7300:bf10:b0:376:b957:bfb with SMTP id
 5a478bee46e88-3856f7563b1mr37326372eec.17.1795972516445; 
 Sun, 29 Nov 2026 09:15:16 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-385672c6f31sm90456956eec.15.2026.11.29.09.15.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 29 Nov 2026 09:15:15 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Ani Sinha <anisinha@redhat.com>, Brian Cain <brian.cain@oss.qualcomm.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>
Subject: [PATCH for-12.0 v3 3/5] linux-user: let targets add notes to core
 dumps
Date: Sun, 29 Nov 2026 09:15:07 -0800
Message-Id: <20261129171509.686114-4-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
References: <20261129171509.686114-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA2OCBTYWx0ZWRfX0UNSaTSgETol
 WheDO3ii/zVtMNl5k1WXnfvytZHcJitfk/Gy5cFJy+zkezYs3H9ADm+rCY8vKsz1lqbFww8dJ4i
 ywukXo7udy3jgHDndjD7pM0DvvK/T8n5yRgu7+mhDdaZyWpKQhovRVjGhgP92GthYV0+XLZduuy
 ldgOGrBVo+qngpY+jz9H58/XssxKgC5mxhuAYoV1MTIjlrYE1angvhFUDWsUygQLafgQk6e+BEN
 PL56I1m8ImkQXBpYw42QXcwpRBaFuOg+H2Xus0OeHBuQYXgC/UP8jF/eDGUSsXfsp4Us05tenWv
 IQUIB0z+vlDdRFyPmy42AtgG43a71hot0a4rCaCCGexN1LhHvzCferehOle6J8CpMYA0upzoS4G
 WaryyWqzTD4PoXLUbtoIv2TAlLMgBQBHryOoaSsFOPQ/NmwYl39LpmwetNps9kJITxB9/5fBsq+
 pzyePCCMQWcRjsdX8pg==
X-Authority-Analysis: v=2.4 cv=Dv3Da2/+ c=1 sm=1 tr=0 ts=6b0c5da6 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=QP29ThLKEn_V7VGjd4QA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA2OCBTYWx0ZWRfX1yZhlIFBiVlO
 GN8hW1HYBi1eAZx62pTiAnilPbvBtBwRLiOYrRJTmtPareUiOeB++Fen3L71SyEGt16bTczorgX
 jkX2NNq7oep5uxQ4jjIGiGhauLfnd5s=
X-Proofpoint-GUID: 4nTu1uOWk6yQcF131b_MLvzy5XT54-NS
X-Proofpoint-ORIG-GUID: 4nTu1uOWk6yQcF131b_MLvzy5XT54-NS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 malwarescore=0 adultscore=0 bulkscore=0
 phishscore=0 clxscore=1015 lowpriorityscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290068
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Y2suYm91dmllckBvc3MucXVhbGNvbW0uY29tPgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxi
cmlhbi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogbGludXgtdXNlci9sb2FkZXIuaCAgfCAg
OSArKysrKysrKysKIGxpbnV4LXVzZXIvZWxmbG9hZC5jIHwgMTQgKysrKysrKysrKysrKysKIDIg
ZmlsZXMgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2xpbnV4LXVzZXIv
bG9hZGVyLmggYi9saW51eC11c2VyL2xvYWRlci5oCmluZGV4IDVkZGQxNDAyNzZjLi5jOTM1ZDI3
ZDBhNSAxMDA2NDQKLS0tIGEvbGludXgtdXNlci9sb2FkZXIuaAorKysgYi9saW51eC11c2VyL2xv
YWRlci5oCkBAIC0xMTIsNiArMTEyLDE1IEBAIHZvaWQgZWxmX2NvcmVfY29weV9yZWdzKHN0cnVj
dCB0YXJnZXRfZWxmX2dyZWdzZXRfdCAqLCBjb25zdCBDUFVBcmNoU3RhdGUgKik7CiAvKiBPbmx5
IGRlZmluZWQgYnkgYSB0YXJnZXQgd2hvc2UgdGFyZ2V0X2VsZi5oIHNldHMgSEFWRV9FTEZfQ09S
RV9GUFJFR1MuICovCiBzdHJ1Y3QgdGFyZ2V0X2VsZl9mcHJlZ3NldF90Owogdm9pZCBlbGZfY29y
ZV9jb3B5X2ZwcmVncyhzdHJ1Y3QgdGFyZ2V0X2VsZl9mcHJlZ3NldF90ICosIGNvbnN0IENQVUFy
Y2hTdGF0ZSAqKTsKKy8qCisgKiBPbmx5IGRlZmluZWQgYnkgYSB0YXJnZXQgd2hvc2UgdGFyZ2V0
X2VsZi5oIHNldHMgSEFWRV9FTEZfQ09SRV9FWFRSQV9OT1RFUy4KKyAqIFRoZSBub3RlcyBmb2xs
b3cgdGhlIHRocmVhZCdzIE5UX1BSU1RBVFVTIChhbmQgTlRfRlBSRUdTRVQpIG5vdGUuCisgKiBl
bGZfY29yZV9leHRyYV9ub3Rlc19zaXplKCkgcmV0dXJucyB0aGUgc2l6ZSBpbiBieXRlcyBvZiB0
aGUgY29tcGxldGUsCisgKiA0LWJ5dGUgYWxpZ25lZCBFTEYgbm90ZXMgdGhhdCBlbGZfY29yZV9m
aWxsX2V4dHJhX25vdGVzKCkgc3RvcmVzIGluIHRoZQorICogYnVmZmVyIGZvciB0aGUgc2FtZSBD
UFUuCisgKi8KK3NpemVfdCBlbGZfY29yZV9leHRyYV9ub3Rlc19zaXplKGNvbnN0IENQVUFyY2hT
dGF0ZSAqKTsKK3ZvaWQgZWxmX2NvcmVfZmlsbF9leHRyYV9ub3Rlcyh2b2lkICpidWYsIGNvbnN0
IENQVUFyY2hTdGF0ZSAqKTsKIAogdHlwZWRlZiBzdHJ1Y3QgewogICAgIGNvbnN0IHVpbnQ4X3Qg
KmltYWdlOwpkaWZmIC0tZ2l0IGEvbGludXgtdXNlci9lbGZsb2FkLmMgYi9saW51eC11c2VyL2Vs
ZmxvYWQuYwppbmRleCBjMTg4ZmEwM2MzMS4uOTNiYjhiMGJiODggMTAwNjQ0Ci0tLSBhL2xpbnV4
LXVzZXIvZWxmbG9hZC5jCisrKyBiL2xpbnV4LXVzZXIvZWxmbG9hZC5jCkBAIC0xNzE3LDYgKzE3
MTcsMTEgQEAgaW50IGxvYWRfZWxmX2JpbmFyeShzdHJ1Y3QgbGludXhfYmlucHJtICpicHJtLCBz
dHJ1Y3QgaW1hZ2VfaW5mbyAqaW5mbykKICAqICAgICBlbnYgLSBjb3B5IHJlZ2lzdGVycyBmcm9t
IGhlcmUKICAqCiAgKiBFeGFtcGxlIGZvciBBUk0gdGFyZ2V0IGlzIHByb3ZpZGVkIGluIHRoaXMg
ZmlsZS4KKyAqCisgKiBBIHRhcmdldCB0aGF0IGhhcyBtb3JlIHBlci10aHJlYWQgc3RhdGUgd29y
dGggZHVtcGluZyBjYW4gYWxzbyBkZWZpbmUKKyAqIEhBVkVfRUxGX0NPUkVfRVhUUkFfTk9URVMg
YW5kIGltcGxlbWVudCBlbGZfY29yZV9leHRyYV9ub3Rlc19zaXplKCkgYW5kCisgKiBlbGZfY29y
ZV9maWxsX2V4dHJhX25vdGVzKCksIHRvIGFkZCBub3RlcyBvZiBpdHMgb3duIGFmdGVyIGVhY2gg
dGhyZWFkJ3MKKyAqIE5UX1BSU1RBVFVTIG5vdGUuCiAgKi8KIAogc3RydWN0IHRhcmdldF9lbGZf
c2lnaW5mbyB7CkBAIC0yMTgzLDYgKzIxODgsMTEgQEAgc3RhdGljIGludCBlbGZfY29yZV9kdW1w
KGludCBzaWduciwgY29uc3QgQ1BVQXJjaFN0YXRlICplbnYpCiAgICAgb2Zmc2V0ICs9IHNpemVf
bm90ZSgiQ09SRSIsIHNpemVvZihzdHJ1Y3QgdGFyZ2V0X2VsZl9wcnN0YXR1cykpICogY3B1czsK
ICNpZmRlZiBIQVZFX0VMRl9DT1JFX0ZQUkVHUwogICAgIG9mZnNldCArPSBzaXplX25vdGUoIkNP
UkUiLCBzaXplb2YodGFyZ2V0X2VsZl9mcHJlZ3NldF90KSkgKiBjcHVzOworI2VuZGlmCisjaWZk
ZWYgSEFWRV9FTEZfQ09SRV9FWFRSQV9OT1RFUworICAgIENQVV9GT1JFQUNIKGNwdV9pdGVyKSB7
CisgICAgICAgIG9mZnNldCArPSBlbGZfY29yZV9leHRyYV9ub3Rlc19zaXplKGNwdV9lbnYoY3B1
X2l0ZXIpKTsKKyAgICB9CiAjZW5kaWYKICAgICBub3RlX3NpemUgPSBvZmZzZXQgLSBub3RlX29m
ZnNldDsKICAgICBkYXRhX29mZnNldCA9IFRBUkdFVF9QQUdFX0FMSUdOKG9mZnNldCk7CkBAIC0y
MjQ1LDYgKzIyNTUsMTAgQEAgc3RhdGljIGludCBlbGZfY29yZV9kdW1wKGludCBzaWduciwgY29u
c3QgQ1BVQXJjaFN0YXRlICplbnYpCiAgICAgICAgICAgICBkcHRyID0gZmlsbF9ub3RlKCZocHRy
LCBOVF9GUFJFR1NFVCwgIkNPUkUiLAogICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzaXpl
b2YodGFyZ2V0X2VsZl9mcHJlZ3NldF90KSk7CiAgICAgICAgICAgICBmaWxsX2ZwcmVnc2V0X25v
dGUoZHB0ciwgY3B1X2l0ZXIpOworI2VuZGlmCisjaWZkZWYgSEFWRV9FTEZfQ09SRV9FWFRSQV9O
T1RFUworICAgICAgICAgICAgZWxmX2NvcmVfZmlsbF9leHRyYV9ub3RlcyhocHRyLCBjcHVfZW52
KGNwdV9pdGVyKSk7CisgICAgICAgICAgICBocHRyICs9IGVsZl9jb3JlX2V4dHJhX25vdGVzX3Np
emUoY3B1X2VudihjcHVfaXRlcikpOwogI2VuZGlmCiAgICAgICAgIH0KIAotLSAKMi4zNC4xCgo=

