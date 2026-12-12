Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447C2606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GSFqNZT6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ch5fEqao
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMv-0006FF-RS; Sat, 12 Dec 2026 10:50:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMt-0006E8-Pq
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:39 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMr-00062P-SY
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:39 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58bqP161409
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Amkes2ExYRN2TFqXi8CjgJh+pV+wwZjPKEyE2kG8iIQ=; b=GSFqNZT6dg0ENiFv
 L/HBF9SYiB1YIoNs69CxLAmMFyKZKY6Xz2Q5ozBPiOdDIk9ImrCccsEJoScBjuFy
 XwQpu5XLImVX1GTdOLldJqShNXxHmGS6Bm8ZRL0j5KUWKAH7LB2jGe8uWXLVqww7
 pzG94G1xVCZo+faaYMfOAJxrvUPcY7mHrtQCgagRy0QMJWT+hZhRDsYXIsEMVdN3
 KRGoobXd1J5rqE2Ki2e8R6O+zBjIC5TuanYqPiuzXCmoBfXHt15J7+2pTsmFClVO
 dgQwZVncmXjmTS/dGu5Tdvkl681RqW6g6ly4Iq41m0K73GuPRj2J3TSU8fgxoT1D
 bjitlw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq10ke-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:26 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-389f9f0bdaaso834507eec.1
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090625; x=1797695425; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Amkes2ExYRN2TFqXi8CjgJh+pV+wwZjPKEyE2kG8iIQ=;
 b=Ch5fEqao9tCfZUFkjTZix2rQgZ7z3Ngnw5rE6G1f3WPO535y/4/MDNZhJ7YbwxyDQW
 erFgCl2LxZAyH9eiJJKmnGpIqgo3qiLygHRgDISliQE9ZfQe45bo50QBgt2+T554rSiO
 Lhlk/fqCKH9+ALKzcBoGMgJfVI3TARmfQ2e0FWI8MooL/4e6qC1GwZzA9wd07oVwIE/s
 7tNONzYLpLI28A/K2oOF9LyTbKaF3w6Dw+S+kb05E7Ne0mjCNjn1fPDT2NqyTsIMNh8T
 rm3eEBkATS+oSkdVbulYc4/oz6npn0XevYiXnjVrQnXyKSpaNql5qH5Irf+wsFFOU5zZ
 xkdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090625; x=1797695425;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Amkes2ExYRN2TFqXi8CjgJh+pV+wwZjPKEyE2kG8iIQ=;
 b=EStnHhPZr7irQZCIb5uqks2tdS3Y7857e3vnae+J88LenKgiAk2XtgFLCnKb8kq0wh
 /9aN+3/8XNYFt6uXeX5BhP4mxtq0uQd0jYnmwht4Jp5ewCaic+oLzi0meoZDRHKsC3M1
 oTAJ3LRhwkclJXQfJPN3mLuU5cylgzVvOEzCRL7X3g4C17ERe+OfovtSvhv1w7d/xrJr
 rqSWdKZfC/M3aN6TiQZ9uwKu56IbQCPwFilPnc5rrHwwxJWQhd/Zo4U0rIDSnqjqrmAv
 rAZIbXWpjhyUytyOWM2WmF6zP7e/ia/4Glp3W9h0YiWS+28Dke2ch2vf+fjMP4q/W4Vf
 CJ5A==
X-Gm-Message-State: AB4q+uEXG63rE4wNFPP2Xi83aoQ7ZIucklYFxN302mOjUkF4/8lGJgwZ
 Yt7yINPTRD4A1cyKOTY7SPFZoq1EHHfWHQrY9zpFplKNckaVjUxJaPGkLhnOP+6ikl4eq/pGRaf
 j80z9KeNzezrnoPkQCxtHBEUNpwurNwiNA1SHHUIRKq3kUlMl68g5B7mpTXH0qBGqRA==
X-Gm-Gg: AZFdTZcSR1od/Fmh7bN2wTw0LKOx7aJ2o6DfovJltdiPS6B7NiHTd2xz34uG+qJ4fDH
 9FKcP7mMLsNUzXQBDcrpVx+SZWw11XB4MvW7MkzpKE0EJHj9VMStUMdyEwNMwqTcYEtg7ZwavcO
 b+5FW9Jm8XBADrz6Ty6dKHLqO1JpgbsG+2MQUB+xz5ZAblilKlUeg+TyRmiF7UdQLnF6tjFh0mY
 U+HvpTktZPBGarx3/KZaoE+hsYlgC0G88L+yQXnVpAVsUXEJour3OI4Dz87rjjmgL4pNsTZ7EIm
 uwaGTzyKjoHcXeLKCYNjuUa9QDmY4SrebpzwQKFe+YRLG1CS/4peFYA56h7UOEh1NqX8jGEbIEQ
 ukgPj4VWHMJH374zsOOB+Dwy7ixH6Jxap/H9JYpi7NRSeuH4b1N/na8CXQzDna28dHtlRq74nVj
 pHniZBYSjy0lxV1pBPDsWh
X-Received: by 2002:a05:7300:7304:b0:386:e4ce:7524 with SMTP id
 5a478bee46e88-389fc983d47mr1401898eec.36.1797090625478; 
 Sat, 12 Dec 2026 07:50:25 -0800 (PST)
X-Received: by 2002:a05:7300:7304:b0:386:e4ce:7524 with SMTP id
 5a478bee46e88-389fc983d47mr1401880eec.36.1797090624997; 
 Sat, 12 Dec 2026 07:50:24 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:24 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>, qemu-stable@nongnu.org
Subject: [PATCH 11/11] target/hexagon: fix vmax and vmin of NaNs
Date: Sat, 12 Dec 2026 07:50:06 -0800
Message-Id: <20261212155006.1321281-12-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfXyOvmmhZCSDcM
 Vgdfp2lGf7RL6MAUOiHktJgT6ffvJMW13HMvJPnfWlAWCeq6UiEo56IMDHMUKxWbvumkEpQXMnS
 sDV4hcmB3pNUDTxkufC4w4DbBAYyYlTYHBh1SqcfqWg2+bY8qEXkkkv+l3MvJ4tll20zKzZPE0h
 U3JSOUKQAESgpak8t3r71Qw1hksYIZYsSmjkqsoGWBnTgxgWHRaOfj0yrkrheBg/lU/aVuQVY7n
 4uaEqbFFY+cfQBDvYQIx//+SXVgc2O97sKjwie8udHmE0DSCGS97/2qHKi9bOj6Epy2uC8E/bZ/
 3SUAsZ8I8ztQ48RuGcungTSaOxEgfQzLUaZ6ceZ+roKGCz6iq/Sn92oz4Qhs9wJbuRkfi5NGVx9
 pA1GAcgj0MIqD59e/nFgN+eSge+T1sckjaZwQezAQ1e9qGp/LeVfKYIwTN/o979V5b5OeJ7NC32
 GCdHQ9eOHeKcC0AR0Sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX1gnSngey9jHn
 rohtxjACkcgBIByOAx0k2aClVt7yQJU6tGlvWvPJWKRSGlYUV+NBFTeCr1IMpoHycL7WMJJaF0s
 ITVUAD/MPcBBUri+mHTWAqFMJ05p0+A=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1d6d42 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=PPkAbQm0bLe6BCK6eIgA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: WWSiYPR4OFsH-YkqkcJSLwxbZxeFu3G1
X-Proofpoint-GUID: WWSiYPR4OFsH-YkqkcJSLwxbZxeFu3G1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120062
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

QSBOYU4gb3BlcmFuZCBtdXN0IGdpdmUgYSBOYU4gb2YgYWxsIG9uZXMsIHdpdGggdGhlIHNpZ24g
b2YgdGhlIE5hTi4gIElmCnRoZSBvcGVyYW5kcyBhcmUgTmFOcyBvZiBib3RoIHNpZ25zLCB0aGUg
bWF4aW11bSBpcyB0aGUgK05hTiBhbmQgdGhlCm1pbmltdW0gaXMgdGhlIC1OYU4uCgpGaXhlczog
Mjg0M2ZjNWZlYjUzICgidGFyZ2V0L2hleGFnb246IGFkZCB2NjggSFZYIElFRUUgZmxvYXQgbWlu
L21heCBpbnNucyIpCkNjOiBxZW11LXN0YWJsZUBub25nbnUub3JnClNpZ25lZC1vZmYtYnk6IEJy
aWFuIENhaW4gPGJyaWFuLmNhaW5Ab3NzLnF1YWxjb21tLmNvbT4KLS0tCiB0YXJnZXQvaGV4YWdv
bi9tbXZlYy9odnhfaWVlZV9mcC5jIHwgMzkgKysrKysrKysrKystLS0tLS0tLS0KIHRlc3RzL3Rj
Zy9oZXhhZ29uL3FmbG9hdF92ODEuYyAgICAgfCA1OSArKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysKIDIgZmlsZXMgY2hhbmdlZCwgODEgaW5zZXJ0aW9ucygrKSwgMTcgZGVsZXRpb25zKC0p
CgpkaWZmIC0tZ2l0IGEvdGFyZ2V0L2hleGFnb24vbW12ZWMvaHZ4X2llZWVfZnAuYyBiL3Rhcmdl
dC9oZXhhZ29uL21tdmVjL2h2eF9pZWVlX2ZwLmMKaW5kZXggYmU4YmM5Yjk0ODUuLjY2NmU4NGNk
MjljIDEwMDY0NAotLS0gYS90YXJnZXQvaGV4YWdvbi9tbXZlYy9odnhfaWVlZV9mcC5jCisrKyBi
L3RhcmdldC9oZXhhZ29uL21tdmVjL2h2eF9pZWVlX2ZwLmMKQEAgLTI3LDQ3ICsyNyw1MiBAQCBm
bG9hdDMyIGZwX3ZkbXB5KGZsb2F0MTYgYTEsIGZsb2F0MTYgYTIsIGZsb2F0MTYgYTMsIGZsb2F0
MTYgYTQsCiAjZGVmaW5lIGZsb2F0MTZfaXNfcG9zX25hbihYKSAoZmxvYXQxNl9pc19hbnlfbmFu
KFgpICYmICFmbG9hdDE2X2lzX25lZyhYKSkKICNkZWZpbmUgZmxvYXQxNl9pc19uZWdfbmFuKFgp
IChmbG9hdDE2X2lzX2FueV9uYW4oWCkgJiYgZmxvYXQxNl9pc19uZWcoWCkpCiAKLS8qIFFmbG9h
dCBtaW4vbWF4IHRyZWF0ICtOYU4gYXMgZ3JlYXRlciB0aGFuICtJTkYgYW5kIC1OYU4gYXMgc21h
bGxlciB0aGFuIC1JTkYgKi8KKy8qCisgKiBRZmxvYXQgbWluL21heCB3aXRoIGEgTmFOIG9wZXJh
bmQgZ2l2ZSBhIE5hTiB3aXRoIGFsbCBvbmVzIGFzIGl0cyBwYXlsb2FkLAorICogd2hhdGV2ZXIg
dGhlIG90aGVyIG9wZXJhbmQgaXMuICArTmFOIGNvdW50cyBhcyBncmVhdGVyIHRoYW4gK0lORiBh
bmQgLU5hTgorICogYXMgc21hbGxlciB0aGFuIC1JTkYsIHNvIGlmIHRoZXJlIGFyZSBOYU5zIG9m
IGJvdGggc2lnbnMgdGhlIG1heGltdW0gaXMKKyAqIHRoZSArTmFOIGFuZCB0aGUgbWluaW11bSBp
cyB0aGUgLU5hTi4KKyAqLwogZmxvYXQzMiBxZl9tYXhfc2YoZmxvYXQzMiBhMSwgZmxvYXQzMiBh
MiwgZmxvYXRfc3RhdHVzICpmcF9zdGF0dXMpCiB7Ci0gICAgaWYgKGZsb2F0MzJfaXNfcG9zX25h
bihhMSkgfHwgZmxvYXQzMl9pc19uZWdfbmFuKGEyKSkgewotICAgICAgICByZXR1cm4gYTE7Cisg
ICAgaWYgKGZsb2F0MzJfaXNfcG9zX25hbihhMSkgfHwgZmxvYXQzMl9pc19wb3NfbmFuKGEyKSkg
eworICAgICAgICByZXR1cm4gbWFrZV9mbG9hdDMyKDB4N2ZmZmZmZmYpOwogICAgIH0KLSAgICBp
ZiAoZmxvYXQzMl9pc19wb3NfbmFuKGEyKSB8fCBmbG9hdDMyX2lzX25lZ19uYW4oYTEpKSB7Ci0g
ICAgICAgIHJldHVybiBhMjsKKyAgICBpZiAoZmxvYXQzMl9pc19uZWdfbmFuKGExKSB8fCBmbG9h
dDMyX2lzX25lZ19uYW4oYTIpKSB7CisgICAgICAgIHJldHVybiBtYWtlX2Zsb2F0MzIoMHhmZmZm
ZmZmZik7CiAgICAgfQogICAgIHJldHVybiBmbG9hdDMyX21heChhMSwgYTIsIGZwX3N0YXR1cyk7
CiB9CiAKIGZsb2F0MzIgcWZfbWluX3NmKGZsb2F0MzIgYTEsIGZsb2F0MzIgYTIsIGZsb2F0X3N0
YXR1cyAqZnBfc3RhdHVzKQogewotICAgIGlmIChmbG9hdDMyX2lzX3Bvc19uYW4oYTEpIHx8IGZs
b2F0MzJfaXNfbmVnX25hbihhMikpIHsKLSAgICAgICAgcmV0dXJuIGEyOworICAgIGlmIChmbG9h
dDMyX2lzX25lZ19uYW4oYTEpIHx8IGZsb2F0MzJfaXNfbmVnX25hbihhMikpIHsKKyAgICAgICAg
cmV0dXJuIG1ha2VfZmxvYXQzMigweGZmZmZmZmZmKTsKICAgICB9Ci0gICAgaWYgKGZsb2F0MzJf
aXNfcG9zX25hbihhMikgfHwgZmxvYXQzMl9pc19uZWdfbmFuKGExKSkgewotICAgICAgICByZXR1
cm4gYTE7CisgICAgaWYgKGZsb2F0MzJfaXNfcG9zX25hbihhMSkgfHwgZmxvYXQzMl9pc19wb3Nf
bmFuKGEyKSkgeworICAgICAgICByZXR1cm4gbWFrZV9mbG9hdDMyKDB4N2ZmZmZmZmYpOwogICAg
IH0KICAgICByZXR1cm4gZmxvYXQzMl9taW4oYTEsIGEyLCBmcF9zdGF0dXMpOwogfQogCiBmbG9h
dDE2IHFmX21heF9oZihmbG9hdDE2IGExLCBmbG9hdDE2IGEyLCBmbG9hdF9zdGF0dXMgKmZwX3N0
YXR1cykKIHsKLSAgICBpZiAoZmxvYXQxNl9pc19wb3NfbmFuKGExKSB8fCBmbG9hdDE2X2lzX25l
Z19uYW4oYTIpKSB7Ci0gICAgICAgIHJldHVybiBhMTsKKyAgICBpZiAoZmxvYXQxNl9pc19wb3Nf
bmFuKGExKSB8fCBmbG9hdDE2X2lzX3Bvc19uYW4oYTIpKSB7CisgICAgICAgIHJldHVybiBtYWtl
X2Zsb2F0MTYoMHg3ZmZmKTsKICAgICB9Ci0gICAgaWYgKGZsb2F0MTZfaXNfcG9zX25hbihhMikg
fHwgZmxvYXQxNl9pc19uZWdfbmFuKGExKSkgewotICAgICAgICByZXR1cm4gYTI7CisgICAgaWYg
KGZsb2F0MTZfaXNfbmVnX25hbihhMSkgfHwgZmxvYXQxNl9pc19uZWdfbmFuKGEyKSkgeworICAg
ICAgICByZXR1cm4gbWFrZV9mbG9hdDE2KDB4ZmZmZik7CiAgICAgfQogICAgIHJldHVybiBmbG9h
dDE2X21heChhMSwgYTIsIGZwX3N0YXR1cyk7CiB9CiAKIGZsb2F0MTYgcWZfbWluX2hmKGZsb2F0
MTYgYTEsIGZsb2F0MTYgYTIsIGZsb2F0X3N0YXR1cyAqZnBfc3RhdHVzKQogewotICAgIGlmIChm
bG9hdDE2X2lzX3Bvc19uYW4oYTEpIHx8IGZsb2F0MTZfaXNfbmVnX25hbihhMikpIHsKLSAgICAg
ICAgcmV0dXJuIGEyOworICAgIGlmIChmbG9hdDE2X2lzX25lZ19uYW4oYTEpIHx8IGZsb2F0MTZf
aXNfbmVnX25hbihhMikpIHsKKyAgICAgICAgcmV0dXJuIG1ha2VfZmxvYXQxNigweGZmZmYpOwog
ICAgIH0KLSAgICBpZiAoZmxvYXQxNl9pc19wb3NfbmFuKGEyKSB8fCBmbG9hdDE2X2lzX25lZ19u
YW4oYTEpKSB7Ci0gICAgICAgIHJldHVybiBhMTsKKyAgICBpZiAoZmxvYXQxNl9pc19wb3NfbmFu
KGExKSB8fCBmbG9hdDE2X2lzX3Bvc19uYW4oYTIpKSB7CisgICAgICAgIHJldHVybiBtYWtlX2Zs
b2F0MTYoMHg3ZmZmKTsKICAgICB9CiAgICAgcmV0dXJuIGZsb2F0MTZfbWluKGExLCBhMiwgZnBf
c3RhdHVzKTsKIH0KZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYyBi
L3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYwppbmRleCBiNmM4YTJlMDRhOC4uNjVkOTgw
ZTU1ZWUgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYworKysgYi90
ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKQEAgLTk1LDYgKzk1LDY0IEBAIHN0YXRpYyB2
b2lkIHRlc3RfcWYzMih2b2lkKQogICAgIGNoZWNrX291dHB1dF93KF9fTElORV9fLCAzKTsKIH0K
IAorLyoKKyAqIFRoZSBtYXhpbXVtIGFuZCB0aGUgbWluaW11bSB3aXRoIGEgTmFOIGlzIGEgTmFO
IG9mIGFsbCBvbmVzLCBvZiB0aGUgc2lnbgorICogb2YgdGhlIE5hTiwgYW5kIGZvciBOYU5zIG9m
IGJvdGggc2lnbnMgaXQgaXMgdGhlIG9uZSB0aGF0IHRoZSBvcmRlciBvZiB0aGUKKyAqIE5hTnMg
Z2l2ZXM6ICtOYU4gaXMgdGhlIG1heGltdW0gYW5kIC1OYU4gaXMgdGhlIG1pbmltdW0uCisgKi8K
K3N0YXRpYyB2b2lkIHRlc3Rfdm1heF92bWluX25hbih2b2lkKQoreworICAgIGFzbSB2b2xhdGls
ZSgKKyAgICAgICAgInIwID0gIzB4M2Y4MDAwMDBcbiIKKyAgICAgICAgInYxID0gdnNwbGF0KHIw
KVxuIgorICAgICAgICAicjAgPSAjMHg3ZmMwMDAwMFxuIgorICAgICAgICAidjIgPSB2c3BsYXQo
cjApXG4iCisgICAgICAgICJyMCA9ICMweGZmYzAwMDAwXG4iCisgICAgICAgICJ2MyA9IHZzcGxh
dChyMClcbiIKKyAgICAgICAgInY0LnNmID0gdm1heCh2MS5zZiwgdjMuc2YpXG4iCisgICAgICAg
ICJ2NS5zZiA9IHZtaW4odjEuc2YsIHYyLnNmKVxuIgorICAgICAgICAidjYuc2YgPSB2bWF4KHYy
LnNmLCB2My5zZilcbiIKKyAgICAgICAgInY3LnNmID0gdm1pbih2Mi5zZiwgdjMuc2YpXG4iCisg
ICAgICAgICJ2bWVtdSglW291dDBdKSA9IHY0XG4iCisgICAgICAgICJ2bWVtdSglW291dDFdKSA9
IHY1XG4iCisgICAgICAgICJ2bWVtdSglW291dDJdKSA9IHY2XG4iCisgICAgICAgICJ2bWVtdSgl
W291dDNdKSA9IHY3XG4iCisgICAgICAgICJyMCA9ICMweDNjMDAzYzAwXG4iCisgICAgICAgICJ2
MSA9IHZzcGxhdChyMClcbiIKKyAgICAgICAgInIwID0gIzB4N2UwMDdlMDBcbiIKKyAgICAgICAg
InYyID0gdnNwbGF0KHIwKVxuIgorICAgICAgICAicjAgPSAjMHhmZTAwZmUwMFxuIgorICAgICAg
ICAidjMgPSB2c3BsYXQocjApXG4iCisgICAgICAgICJ2NC5oZiA9IHZtYXgodjEuaGYsIHYzLmhm
KVxuIgorICAgICAgICAidjUuaGYgPSB2bWluKHYxLmhmLCB2Mi5oZilcbiIKKyAgICAgICAgInY2
LmhmID0gdm1heCh2Mi5oZiwgdjMuaGYpXG4iCisgICAgICAgICJ2Ny5oZiA9IHZtaW4odjIuaGYs
IHYzLmhmKVxuIgorICAgICAgICAidm1lbXUoJVtvdXQ0XSkgPSB2NFxuIgorICAgICAgICAidm1l
bXUoJVtvdXQ1XSkgPSB2NVxuIgorICAgICAgICAidm1lbXUoJVtvdXQ2XSkgPSB2NlxuIgorICAg
ICAgICAidm1lbXUoJVtvdXQ3XSkgPSB2N1xuIgorICAgICAgICA6CisgICAgICAgIDogW291dDBd
ICJyIigmb3V0cHV0WzBdKSwgW291dDFdICJyIigmb3V0cHV0WzFdKSwKKyAgICAgICAgICBbb3V0
Ml0gInIiKCZvdXRwdXRbMl0pLCBbb3V0M10gInIiKCZvdXRwdXRbM10pLAorICAgICAgICAgIFtv
dXQ0XSAiciIoJm91dHB1dFs0XSksIFtvdXQ1XSAiciIoJm91dHB1dFs1XSksCisgICAgICAgICAg
W291dDZdICJyIigmb3V0cHV0WzZdKSwgW291dDddICJyIigmb3V0cHV0WzddKQorICAgICAgICA6
ICJyMCIsICJ2MSIsICJ2MiIsICJ2MyIsICJ2NCIsICJ2NSIsICJ2NiIsICJ2NyIsICJtZW1vcnki
KTsKKworICAgIGV4cGVjdF93KDAsIDB4ZmZmZmZmZmYpOworICAgIGV4cGVjdF93KDEsIDB4N2Zm
ZmZmZmYpOworICAgIGV4cGVjdF93KDIsIDB4N2ZmZmZmZmYpOworICAgIGV4cGVjdF93KDMsIDB4
ZmZmZmZmZmYpOworICAgIGNoZWNrX291dHB1dF93KF9fTElORV9fLCA0KTsKKyAgICBmb3IgKGlu
dCBpID0gMDsgaSA8IDQ7IGkrKykgeworICAgICAgICBvdXRwdXRbaV0gPSBvdXRwdXRbNCArIGld
OworICAgIH0KKyAgICBleHBlY3RfaCgwLCAweGZmZmYpOworICAgIGV4cGVjdF9oKDEsIDB4N2Zm
Zik7CisgICAgZXhwZWN0X2goMiwgMHg3ZmZmKTsKKyAgICBleHBlY3RfaCgzLCAweGZmZmYpOwor
ICAgIGNoZWNrX291dHB1dF9oKF9fTElORV9fLCA0KTsKK30KKwogLyoKICAqIFRoZSBleHBvbmVu
dCBvZiB0aGUgTmFOcyBhbmQgaW5maW5pdGllcyBvZiBxZjE2OiBhIG5lZ2F0aXZlIG9uZSBpcyBh
IHFmMTYKICAqIHZhbHVlIHdpdGggdGhlIHNpZ24gYml0IHNldCwgd2hpY2ggbXVzdCBub3QgYmUg
ZXh0ZW5kZWQgdG8gbW9yZSB0aGFuIDE2IGJpdHMuCkBAIC01NzgsNiArNjM2LDcgQEAgaW50IG1h
aW4oKQogICAgIHRlc3RfcWYzMigpOwogICAgIHRlc3RfcWZfbmVnYXRpdmVfcG93ZXJfb2ZfdHdv
KCk7CiAgICAgdGVzdF9xZjE2X2lsb2cyX25hbl9pbmYoKTsKKyAgICB0ZXN0X3ZtYXhfdm1pbl9u
YW4oKTsKICAgICB0ZXN0X3FmMzJfYmZfY29udmVyc2lvbigpOwogICAgIHRlc3RfcWZfemVyb19u
ZWdhdGl2ZSgpOwogICAgIHRlc3RfcWZfZW5jb2RpbmcoKTsKLS0gCjIuMzQuMQoK

