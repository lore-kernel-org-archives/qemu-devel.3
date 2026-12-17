Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B8A606A31D
	for <qemu-devel@archiver.kernel.org>; Thu, 17 Dec 2026 02:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MT3zM5gT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZcGpnthC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xe0sw-0002xj-1M; Wed, 16 Dec 2026 21:06:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sh-0002se-Ew
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:07 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xe0sd-0001Ta-Ub
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 21:06:06 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGNu4bJ965436
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 TRVTrEb0vJ1cdO6WvuP/fbHWuf9HKu5RpZeLOkhQDYM=; b=MT3zM5gTUf7OMSEf
 L4OalYauuDqevi5kSlgo/kn8vASbH5cbZnXV26iIOMQlkNjnGSnd88zujdB1wg45
 opiZIzSfPv7hWtjbtpXzBW8TrYGCG/YMokILSNDTY2fdh7SdhkSBEjA3urBuh/zz
 rGTsXqdy55j/T0aFpJ2cMDhgrFJgSCIwWVj08U3/N1Y2Tt816028YOnE2e4n15D8
 f8Y+eGs/wpysyX9L86BbGm1aBuhHkPx5txbS5UH3Esf/sbhxcA7yJCRCAt0OL3iJ
 KBn/j4ppuT9UbZw1chis4BNlJ4JI/+Epb5CV0TsyM+V2MSAzmbSGyLsQ7MtFdXDf
 KHkhfA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbhx16-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Thu, 17 Dec 2026 02:05:52 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso227020eec.0
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797473152; x=1798077952; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TRVTrEb0vJ1cdO6WvuP/fbHWuf9HKu5RpZeLOkhQDYM=;
 b=ZcGpnthCs3h8lzyY0PmWiF7TWaX5/ghLiCrUnAFMzmWg+Z2gJxufqVqUhxJuhU6AI/
 L+hQmq/Ma5B8nZCPvCPzenTF+8TzhXLffTHzoyYEfKizmhGtpXB45hzDv4LENTmIDYqy
 3h6tdqm0U7VzKq+Igt9Wnvmw5xVWegF+ptWTUOc1k9zTT83DEOaZgETbJJB6G40yImSh
 /SUXI1GGulv8/TkRoXs/duov6xbAEBdzimMhosz/xu4Wg5hQjJPaua4wAccHS0E+TkY0
 7lqWA2XUXs6Hkq7f47X1zRKqqU7f8gN1Z7l4vP5Xx+ZopZ+tKhLbtN3D3G2RL+2Tq9Cq
 OY2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797473152; x=1798077952;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TRVTrEb0vJ1cdO6WvuP/fbHWuf9HKu5RpZeLOkhQDYM=;
 b=YP/RZ5pyop+iXVIce4nvr+WjyT/HJKXioRTOhz3toiozv59cu+gRzi1dLNOGQghCJ1
 bmnA34LMvEnvVPtk80EO3T+lq+x+tJxxbLEyoWS6i9y0FWMaNiqGVkVMlaIYL9hikeQI
 IeIQBXee8No+uzoZ9cxp2rU7yzK6/w+ixeEbzqSObAamLrWYYS5MY9JU1kpqIYcoWh+l
 DYGrWicE+Nsgd5uXyW9lPLM523/PFdNkQGP7Ab1hXHPSDyle3jQVl7pQB/2Q3SY7dIWU
 ZsWygbhst6cvnfB5dxapULxHvG0X92+SzuVnXy8Ju8I444ZEx7tgbT3GToBUsKSeUPyH
 x5BA==
X-Gm-Message-State: AB4q+uHc6K2KndWemBzhiZAo0NvJCwfNcmsIkL8KhQfgrDMGCoaMgZC4
 /sDGkfCCN71yt/8BTsVRO18aqVfeNxAPx1I0VQDZWEA3aCBr6BBSDhoKIDLh3wPGbat0o4x5LEY
 qw98Z+K1qNfACzVcj7tJZ99Su+QSSCDU2RXfQZeEbhE+KkvmlKKBym3wo8fplmR8eYA==
X-Gm-Gg: AZFdTZdnokHcH6mIG91CmBOhSk1qhr5ZY6DbyyKMmSh6t5Y+eLFI5TwpB5U8QKtSM8C
 KPGPqMLCqXrwdJrc2JdxKR9OKK3oXymyBOwFd/KxLYdjlhA1ckpws156gFn74FfJo2Erjk5vsrs
 PVHbawxmF8/T/BiFjKkNCquJod9EhfVPPz3BIk3t9l1wob4RlbeB2i98vc8168FsBiZp/GZcwLy
 wfZTcSZF63+UC+h25kKpz406zmI6kMYmz7buHJx8M8O7uGBeHBWGiG/eMQL/1yfqCBtoP07CnQj
 YqVpx8gEb7pLuclPy6IU0etjDN972/vzdh+FharitWY6YIFafhPNU6xZMKCyq8UjPxKNbhwWN6p
 pmbksOd0DQwgCRhdw4wBFmKChA9KU38KL/G8yMYd0JPdpK71E7m16SHU+dPVrvDkqZG3ulhnFjE
 Yhh1Qp63J2CiHaM0X0ClvG14PEAndn8waa
X-Received: by 2002:a05:7300:a286:b0:387:47d9:aa0e with SMTP id
 5a478bee46e88-38a72677764mr255020eec.31.1797473151850; 
 Wed, 16 Dec 2026 18:05:51 -0800 (PST)
X-Received: by 2002:a05:7300:a286:b0:387:47d9:aa0e with SMTP id
 5a478bee46e88-38a72677764mr254995eec.31.1797473151354; 
 Wed, 16 Dec 2026 18:05:51 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a419c9ee9sm16012037eec.7.2026.12.16.18.05.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 18:05:48 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org, richard.henderson@linaro.org,
 peter.maydell@linaro.org
Cc: brian.cain@oss.qualcomm.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>
Subject: [PULL 23/35] tests/qtest/qcom-dsp-test: don't leak the test paths
Date: Wed, 16 Dec 2026 18:04:51 -0800
Message-Id: <20261217020503.579134-24-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
References: <20261217020503.579134-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-GUID: 4OmwPBgMTINrcwFi8dQRBSpJ8n-7hnbJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX+sa5vE7z00qW
 BWwpu7yyiXC+yRSZJ222qrAWyoZwIDJC+SHtf8RUJx0KqjwkXjILRPUFHO3qbMDpZCcon4CPM/n
 TrrZaCoCwFUe6zJ0jlKpJefpVNU7gAM=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b234380 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=hGWcL5QDeEt3GGjQUEgA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 4OmwPBgMTINrcwFi8dQRBSpJ8n-7hnbJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAwOCBTYWx0ZWRfX5ksta7hNhB9r
 9kesZFwDSmDZddtluAOk8m86iRrU1lZWOUo0kDNjdRO0YJPQq95XRFGt2Kt2cpFLzalIVmXEPX9
 cmkuTzvV+JOnuAutHEpuHwLP8LibYixuyTnPLhZ3mqpoZuzSyEyj4mBqFGtaBG5ELiCfRF0sdsj
 dtb5NY1KQPqsZtyCPG2QvAw8S7FkAADAxwf1hfBTerhwsbI5w/DZxA4kxGdBX/PCa+960j27xHx
 GZrwnpwVfi7huqoE9FSmtG7rmOnPNYkHIRgx7pNgC6kZ0mEGrILhty4b7m/FfiEtfDgMWNOTJwF
 7Y+/X3miIwKXYw8YGoYRZXpqPr/EpwbEfr/oM3MBF0Ms1tP8GlZKBTT7rJWsfXpYcsB0TR9xesS
 wiU4c3+J4K9WzfaXfyM3CNFHopBDkedDK5tPzv6+M/oyIqSf6sNAOXk5IgqLI+jbnz3phzahhBu
 9/e3IhDc5F3JES98EiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170008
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

VGhlIGxvb3Agb3ZlciB0aGUgbWFjaGluZXMgYXNzaWducyB0aGUgcGF0aCBvZiBlYWNoIHRlc3Qg
dG8gb25lIHZhcmlhYmxlIHRoYXQKaXMgZ19hdXRvZnJlZSwgc28gb25seSB0aGUgbGFzdCBwYXRo
IGlzIGZyZWVkIGFuZCBMZWFrU2FuaXRpemVyIGZhaWxzIHRoZQp0ZXN0LiBVc2Ugb25lIHZhcmlh
YmxlIGZvciBlYWNoIHBhdGguCgpSZXZpZXdlZC1ieTogUGV0ZXIgTWF5ZGVsbCA8cGV0ZXIubWF5
ZGVsbEBsaW5hcm8ub3JnPgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWluQG9z
cy5xdWFsY29tbS5jb20+Ci0tLQogdGVzdHMvcXRlc3QvcWNvbS1kc3AtdGVzdC5jIHwgMTYgKysr
KysrKysrLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgNyBkZWxldGlv
bnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy9xdGVzdC9xY29tLWRzcC10ZXN0LmMgYi90ZXN0cy9x
dGVzdC9xY29tLWRzcC10ZXN0LmMKaW5kZXggOWNjYTZhODM1ZDAuLmQ3NmVlZjAwZGMyIDEwMDY0
NAotLS0gYS90ZXN0cy9xdGVzdC9xY29tLWRzcC10ZXN0LmMKKysrIGIvdGVzdHMvcXRlc3QvcWNv
bS1kc3AtdGVzdC5jCkBAIC05NywxNCArOTcsMTYgQEAgaW50IG1haW4oaW50IGFyZ2MsIGNoYXIg
Kiphcmd2KQogCiAgICAgZm9yIChzaXplX3QgaSA9IDA7IGkgPCBBUlJBWV9TSVpFKHFjb21fZHNw
X21hY2hpbmVzKTsgaSsrKSB7CiAgICAgICAgIGNvbnN0IGNoYXIgKm5hbWUgPSBxY29tX2RzcF9t
YWNoaW5lc1tpXTsKLSAgICAgICAgZ19hdXRvZnJlZSBjaGFyICpwYXRoID0gTlVMTDsKKyAgICAg
ICAgZ19hdXRvZnJlZSBjaGFyICpjb25zb2xlX3BhdGggPQorICAgICAgICAgICAgZ19zdHJkdXBf
cHJpbnRmKCIvcWNvbS1kc3AvJXMvY29uc29sZSIsIG5hbWUpOworICAgICAgICBnX2F1dG9mcmVl
IGNoYXIgKnNsb3RzX3BhdGggPQorICAgICAgICAgICAgZ19zdHJkdXBfcHJpbnRmKCIvcWNvbS1k
c3AvJXMvdmlydGlvLXNsb3RzIiwgbmFtZSk7CisgICAgICAgIGdfYXV0b2ZyZWUgY2hhciAqZHJp
dmVfcGF0aCA9CisgICAgICAgICAgICBnX3N0cmR1cF9wcmludGYoIi9xY29tLWRzcC8lcy9kZWZh
dWx0LWRyaXZlIiwgbmFtZSk7CiAKLSAgICAgICAgcGF0aCA9IGdfc3RyZHVwX3ByaW50ZigiL3Fj
b20tZHNwLyVzL2NvbnNvbGUiLCBuYW1lKTsKLSAgICAgICAgcXRlc3RfYWRkX2RhdGFfZnVuYyhw
YXRoLCBuYW1lLCB0ZXN0X2NvbnNvbGUpOwotICAgICAgICBwYXRoID0gZ19zdHJkdXBfcHJpbnRm
KCIvcWNvbS1kc3AvJXMvdmlydGlvLXNsb3RzIiwgbmFtZSk7Ci0gICAgICAgIHF0ZXN0X2FkZF9k
YXRhX2Z1bmMocGF0aCwgbmFtZSwgdGVzdF92aXJ0aW9fc2xvdHMpOwotICAgICAgICBwYXRoID0g
Z19zdHJkdXBfcHJpbnRmKCIvcWNvbS1kc3AvJXMvZGVmYXVsdC1kcml2ZSIsIG5hbWUpOwotICAg
ICAgICBxdGVzdF9hZGRfZGF0YV9mdW5jKHBhdGgsIG5hbWUsIHRlc3RfZGVmYXVsdF9kcml2ZSk7
CisgICAgICAgIHF0ZXN0X2FkZF9kYXRhX2Z1bmMoY29uc29sZV9wYXRoLCBuYW1lLCB0ZXN0X2Nv
bnNvbGUpOworICAgICAgICBxdGVzdF9hZGRfZGF0YV9mdW5jKHNsb3RzX3BhdGgsIG5hbWUsIHRl
c3RfdmlydGlvX3Nsb3RzKTsKKyAgICAgICAgcXRlc3RfYWRkX2RhdGFfZnVuYyhkcml2ZV9wYXRo
LCBuYW1lLCB0ZXN0X2RlZmF1bHRfZHJpdmUpOwogICAgIH0KIAogICAgIHF0ZXN0X2FkZF9kYXRh
X2Z1bmMoIi9xY29tLWRzcC9zbTg5NzUtbnNwL3RjbSIsIE5VTEwsIHRlc3RfdGNtKTsKLS0gCjIu
MzQuMQoK

