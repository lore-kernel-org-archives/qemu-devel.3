Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA10606A31D
	for <qemu-devel@archiver.kernel.org>; Wed,  9 Dec 2026 11:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=unpredictable.fr header.i=@unpredictable.fr header.a=rsa-sha256 header.s=sig1 header.b=zzNHJk4C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xbFeo-0008A3-Pw; Wed, 09 Dec 2026 06:16:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xbFeY-00087p-S4
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:16:07 -0500
Received: from mr-2002h-snip6-11.eps.apple.com ([2a01:b747:3000:201::5d]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed@unpredictable.fr>)
 id 1xbFeS-0007Dk-LU
 for qemu-devel@nongnu.org; Wed, 09 Dec 2026 06:16:06 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-4 (Postfix) with ESMTPS id
 2146018001AE; Wed, 09 Dec 2026 11:15:47 +0000 (UTC)
X-ICL-RepId: 01a25a84-462f-7913-b368-326ef55fb8de
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=unpredictable.fr;
 s=sig1; t=1796814950; x=1828350950;
 bh=n2KyMhUW7A3jSyyARmQEurN4wtPnDnzHAcAQ3eGss20=;
 h=Content-Type:Mime-Version:Subject:From:Date:Message-Id:To:x-icloud-hme;
 b=zzNHJk4Ceo0T9+18uoWlECLc4J6HSPyOByLn8tJyEt2qiE22hyj4KZe7TAdzFfhhR4+2cdUdNCHY809pe0cJcZ0Mxr+RcD3va6UOJ8l3x/47qoYQr1G3lB6bMB0fSGi/pWWMY2JOGI+2sVx0VIqcHBHHw4sBMmR8+97WQz2+sPC1EKJrOx31DwkDz3AZ9mWtb/y9hbhy1JAT4uScs09d2IJfc19f9gBPN/wuBPjSUPrHaXAh7MlMiLygEvlYlccveyB1m4mrsLOzyQdGkz+5AKoAVGOCzCZsMKE9qKClJ6uTv4Vq8JbDOq/JsxeLd/F1w/ToobIaka65vnc+QcIlXQ==
mail-alias-created-date: 1752046281608
Received: from smtpclient.apple (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-4 (Postfix) with ESMTPSA id
 5394518001EC; Wed, 09 Dec 2026 11:15:42 +0000 (UTC)
Content-Type: text/plain;
	charset=utf-8
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] pcie: block DMA access to ECAM
From: Mohamed Mediouni <mohamed@unpredictable.fr>
In-Reply-To: <1e5513374ad5a11502dec507f626a24325ec23ae.1796772056.git.mst@redhat.com>
Date: Wed, 9 Dec 2026 12:15:29 +0100
Cc: qemu-devel@nongnu.org, Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?utf-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>,
 Alexander Graf <agraf@csgraf.de>, Peter Maydell <peter.maydell@linaro.org>,
 Pedro Barbuda <pbarbuda@microsoft.com>, Zhao Liu <zhao1.liu@intel.com>,
 Roman Bolshakov <rbolshakov@ddn.com>,
 Phil Dennis-Jordan <phil@philjordan.eu>,
 Reinoud Zandijk <reinoud@netbsd.org>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>, David Hildenbrand <david@kernel.org>,
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>,
 Matthew Rosato <mjrosato@linux.ibm.com>,
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 Artyom Tarasenko <atar4qemu@gmail.com>, kvm@vger.kernel.org,
 qemu-arm@nongnu.org, qemu-riscv@nongnu.org, qemu-s390x@nongnu.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <BDFE2D43-E12A-45BC-9A78-7802475B957C@unpredictable.fr>
References: <1e5513374ad5a11502dec507f626a24325ec23ae.1796772056.git.mst@redhat.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-Proofpoint-ORIG-GUID: 6rkebJuQNymshtrptrPfnCXzOWCpNDWB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX1gnUv69HiMIB
 d6HmyYOj24PM8fZTdmP/SNU5N7U62/Ni3wSjtPXPmr9uo+wnVZjYLf/br8MbNMc4suCIZZRbsNt
 lD9Qr97n8wV0Z0j61RPs0CM5p8Gyfpo=
X-Proofpoint-GUID: 6rkebJuQNymshtrptrPfnCXzOWCpNDWB
X-Authority-Info-Out: v=2.4 cv=B8AsQ+tM c=1 sm=1 tr=0 ts=6b193865
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=AZoGnDOZhPiq548KR6q9:22 a=Vpj2fpR8UjNFLVzWsg5h:22
 a=p0WdMEafAAAA:8 a=20KFwNOVAAAA:8 a=KKAkSRfTAAAA:8 a=XZLSVc_YjGLZ1a0v-o4A:9
 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX5wFckRiaqQ+S
 mPsJK9k/ef7aQwgE83WLzhA37dlTk/hzeaPJwMgxxixHDPbHda+wicH47t4Y8ULwHMNhpEQlY0o
 3dCoz4QkGujUGE5fQ/f9r9tLv+LAMSX3FFL65bCw9Mv89ZqIwC3JEn+/8+yy+RQxLA684uBfMNd
 omW3H87g+pEEgD2SlQKPnAco3pCw+1sLZtgcvnKJDdLTMRHPzb74oePaMoDJgs31J4UkrG716ND
 18WxzXlMfA+B1EzHUoNxd/s7toGueo31M28VRZEaDWXt8iftN6yku8PneGG7w1OaP6Ms939gwbm
 2zMtGkdfyjt1Oy/pE3OAENeqKk5kHEbeTjB4/UFGrlCLBkGbPvGI4G5Y5iPVnU=
X-JNJ: AAAAAAABcJgvLwimcO/WHDUO10UdegWrDFTs8l3+W3B6FH8djaB71HKuGIVnVNFkp+fEUM
 vwG5N1sX1LVq7ACM87XHoCHypd8IVLAnr69kZM5CXTLbNIWEkL/I2MUmQO4UZa63Cq0/ww
 pS+HOjWRco2s8iOPUgK11NxVWgX2MjNdERX2Ti/JvIC8KmN/Av2Nb2FrE2yAxpDIKTOFUD
 3t7VWrdrRUvQuP9va5nr4VG3YtrjqQXd0O/BJ+OrbmLBUJ2vErswgdk0SfDpFWRjivi98R
 49DVix4DcJK8SA6hHAowKiBPcT0muQ0epLBldJNuj31rHuzo5xOkofexVwacp05on5ckwe
 f5jgloFNfgqXbT12AywufPF87juO281iPXo7UJaweUYzP8DdciuNt361rLb3GWHZNZDiCI
 MX/ekDEsDTiS/EgfQYPjC4t7i0gx+HbIxmBrzEbwVN5GbToobfMgCwnm6kI6ica0I9MRQD
 mwOGbbL5027dirgdA62gDknmESaptbClXCQlEkwXLID9Nh7+of18wGMUetBYvclt+E3OUH
 XTDemljhrORPvZJJl9+L6nPs3y5CRiCT/AjPqNmlwBtttkeXuVO3WhrF1/j6kFcM5ZVyJH
 Rg3IfsxxdduHUJVjwRkSn31Wz+GkzyidBNht/JaI35P+3VPupBaTjTnkSnmNaG15qzEzwQ
 4m2iHYNswZS02wZmZ4LC390UgFysEPy0inRwsm87uKbn+v7Z2Y8sGxiBMWekPVxiKfObaa
 5CHP1KHo94wfzOxKi7TBeQeIbIkpMoZuMnd/Sne0ioVq3Ca19Cn2U0odsZ2+FUzqae9OOl
 erH+z5Fg6CzLUdhf0Uof45YOo1ppg8nj8w8NHTXLbRS8BbLR+1EzgwM3tId33K339U9toW
 FBomqm5h1LxgABh1ll1eZ8zzm3s3fONmoJ39rdOus3yXJEzM1ntFpeByQ9LRvcJcCJY5+z
 nYX0VTQBwEW1u3BPHRv1BsdI2esj4QSgUtpWgU4j1Y5XA6FEkYWThrW2ZxaGBRM3KcaUbn
 dzBEAXSJJUAtebi+rsZjjAM2l1cDeQb0t0//PHtdDBm+arbx7biTtqsRRZyOQ55pfsTf7W
 ddz1704m33UWu2a9ZU7mz7XLeNXq7wQEsDmh1wuBoe6d6OUjgZxDtWc8LTasKk8hwfKkUm
 B17+kh/3bA/phIoiS2A3FrAgPTtMv/9sO3JJx/3Fri0z4yC+kP5dd/zBuRfB3BB509m8wA
 OVcYCWoGDrUls2DJk7/AtwXcqXR1q4V9JubhhN21k2vaZ2NC5PQN1r8yddq6EciUjmJN2E
 4fymvkmdOf3+yCGlu0iOaiLWaeJkuDukQLRibxMs4LssJdV09r22R0R7K8JxsXkuBvP9CI
 +xdgOlHPtYGI5N/cpfbWhhiuoYpUQh2KEW4WBBQ3NNOoduhhYR9bFquovchBhG2x/9D+6p
 VZ+g3HjrIAyiPY8Q/4cMvd1QnS0BkOKzpiEcvI48Oo3P54SMnHDiaLXaZYVszyWPk3vQwj
 ux09vKQAOPZeIAnzXcbILT+0eTLrjSYwXCKdPm43SqNbY7qHWB8ouw9fyzZbDe5dTQTIVF
 DRewcYGYC6GDkq/avRqP+UNKHKzvo9TTUrNYqv+FOHqpIVxBjZDSuhH88KGHEPYE1WW56r
 UdJDDH4WviEpF9bVbV5FUp1/LZScRXED0vVcN8dOwG6Ght5xE1pJiaOg5BX4BEvjZ9l+cS
 0l+FJpwqNVqD/rDmk8O9Bp483GvULOgWeDGc5N0Bsi0kb3BKZ8aIq29KVQQ6dhjZL3LYpL
 CWSLfZRmtvHgjvGK+ZmkIUt8CCsJN81Cswe5wvYVPg3LA24=
Received-SPF: pass client-ip=2a01:b747:3000:201::5d;
 envelope-from=mohamed@unpredictable.fr; helo=outbound.mr.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> On 9. Dec 2026, at 00:23, Michael S. Tsirkin <mst@redhat.com> wrote:
>=20
> PCIe devices normally should not be able to target the ECAM with DMA:
> the PCI express spec says things like (emphasis mine):
>    For those systems that implement the ECAM, the PCI Express Host
>    Bridge is required to translate the memory-mapped PCI Express
>    Configuration Space *accesses from the host processor* to PCI =
Express
>    configuration transactions.
>=20
> But in QEMU, the ECAM is just MMIO, and QEMU is using same access =
rules
> for devices as for the CPU (esp when no IOMMU).  Thus, any device that
> can issue a memory access can corrupt PCI config, triggering things =
like
> reset,hotplug etc which we never envisioned to be device-triggerable.
>=20
> To fix, add is_cpu flag to MemTxAttrs, make CPU accesses set it, and
> make ECAM reject accesses without it.  This way, device accesses to =
ECAM
> fail like they do on real hardware.
>=20
> Fixes: a9f49946113 ("pcie_host: pcie_host: introduce pcie_host to =
handle MMIO for pcie extended config space")
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4895
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/5140
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4521
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4522
> Fixes: https://gitlab.com/qemu-project/qemu/-/work_items/4088
> Message-Id: =
<f43e22af81d1f9d88df0a5172df08ac51e6f8d5d.1796751647.git.mst@redhat.com>
> CVE: CVE-2026-144214
> AI-used-for: code
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

For WHP/HVF:

Reviewed-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

This makes me a bit curious though on whether actual hardware allows
this or not, might depend on the platform. Tbh I don=E2=80=99t see this =
one
as a security bug.

> ---
>=20
> Changes from v1:
> is_dma->is_cpu + set it on all cpu paths
>=20
> The patch is much more intrusive now.
> Let's see what Peter comes up with, before we
> decide.
>=20
> include/exec/memattrs.h       |  3 +++
> include/system/dma.h          |  1 +
> target/i386/cpu.h             |  3 ++-
> accel/kvm/kvm-all.c           |  5 ++++-
> accel/tcg/cputlb.c            |  1 +
> gdbstub/system.c              |  3 ++-
> hw/pci/pcie_host.c            | 17 +++++++++++++++++
> system/qtest.c                | 26 +++++++++++++-------------
> target/arm/hvf/hvf.c          |  4 ++--
> target/arm/whpx/whpx-all.c    |  4 ++--
> target/i386/hvf/hvf.c         |  2 +-
> target/i386/nvmm/nvmm-all.c   |  4 ++--
> target/i386/whpx/whpx-all.c   |  2 +-
> target/microblaze/op_helper.c |  4 ++--
> target/riscv/kvm/kvm-cpu.c    |  2 +-
> target/s390x/diag.c           |  4 ++--
> target/sparc/ldst_helper.c    | 20 ++++++++++----------
> 17 files changed, 66 insertions(+), 39 deletions(-)
>=20
> diff --git a/include/exec/memattrs.h b/include/exec/memattrs.h
> index 52ee9552491..b0d22e6b185 100644
> --- a/include/exec/memattrs.h
> +++ b/include/exec/memattrs.h
> @@ -48,6 +48,8 @@ typedef struct MemTxAttrs {
>     unsigned int debug:1;
>     /* Requester ID (for MSI for example) */
>     unsigned int requester_id:16;
> +    /* Access by CPU (as opposed to device DMA) */
> +    unsigned int is_cpu:1;
>=20
>     /*
>      * PID (PCI PASID) support: Limited to 8 bits process identifier.
> @@ -78,6 +80,7 @@ QEMU_BUILD_BUG_ON(sizeof(MemTxAttrs) > 8);
>  * from "didn't specify" if necessary).
>  */
> #define MEMTXATTRS_UNSPECIFIED ((MemTxAttrs) { .unspecified =3D true =
})
> +#define MEMTXATTRS_CPU ((MemTxAttrs) { .is_cpu =3D 1, .unspecified =3D =
true })
>=20
> /* New-style MMIO accessors can indicate that the transaction failed.
>  * A zero (MEMTX_OK) response means success; anything else is a =
failure
> diff --git a/include/system/dma.h b/include/system/dma.h
> index 82e7ad54374..c1e5652716a 100644
> --- a/include/system/dma.h
> +++ b/include/system/dma.h
> @@ -84,6 +84,7 @@ static inline MemTxResult =
dma_memory_rw_relaxed(AddressSpace *as,
>                                                 DMADirection dir,
>                                                 MemTxAttrs attrs)
> {
> +    attrs.is_cpu =3D 0;
>     return address_space_rw(as, addr, attrs,
>                             buf, len, dir =3D=3D =
DMA_DIRECTION_FROM_DEVICE);
> }
> diff --git a/target/i386/cpu.h b/target/i386/cpu.h
> index 3945e90371b..a23d9559325 100644
> --- a/target/i386/cpu.h
> +++ b/target/i386/cpu.h
> @@ -2898,7 +2898,8 @@ static inline uint32_t =
cpu_compute_eflags(CPUX86State *env)
>=20
> static inline MemTxAttrs cpu_get_mem_attrs(CPUX86State *env)
> {
> -    return ((MemTxAttrs) { .secure =3D (env->hflags & HF_SMM_MASK) !=3D=
 0 });
> +    return ((MemTxAttrs) { .secure =3D (env->hflags & HF_SMM_MASK) !=3D=
 0,
> +                           .is_cpu =3D 1 });
> }
>=20
> static inline int32_t x86_get_a20_mask(CPUX86State *env)
> diff --git a/accel/kvm/kvm-all.c b/accel/kvm/kvm-all.c
> index 411f28dde21..bdb65b4d837 100644
> --- a/accel/kvm/kvm-all.c
> +++ b/accel/kvm/kvm-all.c
> @@ -3144,6 +3144,8 @@ static void kvm_handle_io(uint16_t port, =
MemTxAttrs attrs, void *data, int direc
>     int i;
>     uint8_t *ptr =3D data;
>=20
> +    /* The vCPU is performing the access */
> +    attrs.is_cpu =3D 1;
>     for (i =3D 0; i < count; i++) {
>         address_space_rw(&address_space_io, port, attrs,
>                          ptr, size,
> @@ -3543,7 +3545,8 @@ int kvm_cpu_exec(CPUState *cpu)
>             ret =3D 0;
>             break;
>         case KVM_EXIT_MMIO:
> -            /* Called outside BQL */
> +            /* Called outside BQL. The vCPU is performing the access. =
*/
> +            attrs.is_cpu =3D 1;
>             address_space_rw(&address_space_memory,
>                              run->mmio.phys_addr, attrs,
>                              run->mmio.data,
> diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
> index d79eae58df8..ecd31a52982 100644
> --- a/accel/tcg/cputlb.c
> +++ b/accel/tcg/cputlb.c
> @@ -1149,6 +1149,7 @@ void tlb_set_page_with_attrs(CPUState *cpu, =
vaddr addr,
>                              hwaddr paddr, MemTxAttrs attrs, int prot,
>                              int mmu_idx, vaddr size)
> {
> +    attrs.is_cpu =3D 1;
>     CPUTLBEntryFull full =3D {
>         .phys_addr =3D paddr,
>         .attrs =3D attrs,
> diff --git a/gdbstub/system.c b/gdbstub/system.c
> index 8a1cdb11db3..29bfa775470 100644
> --- a/gdbstub/system.c
> +++ b/gdbstub/system.c
> @@ -459,8 +459,9 @@ int gdb_target_memory_rw_debug(CPUState *cpu, =
hwaddr addr,
>                                uint8_t *buf, int len, bool is_write)
> {
>     if (phy_memory_mode) {
> +        MemTxAttrs attrs =3D { .debug =3D 1 };
>         MemTxResult res =3D address_space_rw(&address_space_memory, =
addr,
> -                                           MEMTXATTRS_UNSPECIFIED, =
buf, len,
> +                                           attrs, buf, len,
>                                            is_write);
>         return res =3D=3D MEMTX_OK ? 0 : -1;
>     }
> diff --git a/hw/pci/pcie_host.c b/hw/pci/pcie_host.c
> index 3717e1a0861..29d911c9241 100644
> --- a/hw/pci/pcie_host.c
> +++ b/hw/pci/pcie_host.c
> @@ -22,6 +22,7 @@
> #include "qemu/osdep.h"
> #include "hw/pci/pci_device.h"
> #include "hw/pci/pcie_host.h"
> +#include "qemu/log.h"
> #include "qemu/module.h"
>=20
> /* a helper function to get a PCIDevice for a given mmconfig address =
*/
> @@ -67,10 +68,26 @@ static uint64_t pcie_mmcfg_data_read(void *opaque,
>     return pci_host_config_read_common(pci_dev, addr, limit, len);
> }
>=20
> +static bool pcie_mmcfg_accepts(void *opaque, hwaddr addr,
> +                                     unsigned size, bool is_write,
> +                                     MemTxAttrs attrs)
> +{
> +    bool ok =3D attrs.is_cpu || attrs.debug;
> +
> +    if (!ok) {
> +        qemu_log_mask(LOG_GUEST_ERROR,
> +                      "pcie_mmcfg: DMA access to ECAM "
> +                      "(offset 0x%"HWADDR_PRIx", size %u, is_write =
%d) rejected\n",
> +                      addr, size, is_write);
> +    }
> +    return ok;
> +}
> +
> static const MemoryRegionOps pcie_mmcfg_ops =3D {
>     .read =3D pcie_mmcfg_data_read,
>     .write =3D pcie_mmcfg_data_write,
>     .endianness =3D DEVICE_LITTLE_ENDIAN,
> +    .valid.accepts =3D pcie_mmcfg_accepts,
> };
>=20
> static void pcie_host_init(Object *obj)
> diff --git a/system/qtest.c b/system/qtest.c
> index 5ff3f9f27d8..e3b203717b3 100644
> --- a/system/qtest.c
> +++ b/system/qtest.c
> @@ -537,22 +537,22 @@ static void qtest_process_command(CharFrontend =
*chr, gchar **words)
>=20
>         if (words[0][5] =3D=3D 'b') {
>             uint8_t data =3D value;
> -            address_space_write(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 &data, 1);
>         } else if (words[0][5] =3D=3D 'w') {
>             uint16_t data =3D value;
>             tswap16s(&data);
> -            address_space_write(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 &data, 2);
>         } else if (words[0][5] =3D=3D 'l') {
>             uint32_t data =3D value;
>             tswap32s(&data);
> -            address_space_write(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 &data, 4);
>         } else if (words[0][5] =3D=3D 'q') {
>             uint64_t data =3D value;
>             tswap64s(&data);
> -            address_space_write(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 &data, 8);
>         }
>         qtest_send(chr, "OK\n");
> @@ -570,21 +570,21 @@ static void qtest_process_command(CharFrontend =
*chr, gchar **words)
>=20
>         if (words[0][4] =3D=3D 'b') {
>             uint8_t data;
> -            address_space_read(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                &data, 1);
>             value =3D data;
>         } else if (words[0][4] =3D=3D 'w') {
>             uint16_t data;
> -            address_space_read(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                &data, 2);
>             value =3D tswap16(data);
>         } else if (words[0][4] =3D=3D 'l') {
>             uint32_t data;
> -            address_space_read(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                &data, 4);
>             value =3D tswap32(data);
>         } else if (words[0][4] =3D=3D 'q') {
> -            address_space_read(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                &value, 8);
>             tswap64s(&value);
>         }
> @@ -604,7 +604,7 @@ static void qtest_process_command(CharFrontend =
*chr, gchar **words)
>         g_assert(len);
>=20
>         data =3D g_malloc(len);
> -        address_space_read(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED, data,
> +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                            len);
>=20
>         enc =3D qemu_hexdump_line(NULL, data, len, 0, 0);
> @@ -625,7 +625,7 @@ static void qtest_process_command(CharFrontend =
*chr, gchar **words)
>         g_assert(ret =3D=3D 0);
>=20
>         data =3D g_malloc(len);
> -        address_space_read(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED, data,
> +        address_space_read(first_cpu->as, addr, MEMTXATTRS_CPU, data,
>                            len);
>         b64_data =3D g_base64_encode(data, len);
>         qtest_sendf(chr, "OK %s\n", b64_data);
> @@ -659,7 +659,7 @@ static void qtest_process_command(CharFrontend =
*chr, gchar **words)
>                 data[i] =3D 0;
>             }
>         }
> -        address_space_write(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED, data,
> +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, =
data,
>                             len);
>         g_free(data);
>=20
> @@ -681,7 +681,7 @@ static void qtest_process_command(CharFrontend =
*chr, gchar **words)
>         if (len) {
>             data =3D g_malloc(len);
>             memset(data, pattern, len);
> -            address_space_write(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED,
> +            address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU,
>                                 data, len);
>             g_free(data);
>         }
> @@ -714,7 +714,7 @@ static void qtest_process_command(CharFrontend =
*chr, gchar **words)
>             out_len =3D MIN(out_len, len);
>         }
>=20
> -        address_space_write(first_cpu->as, addr, =
MEMTXATTRS_UNSPECIFIED, data,
> +        address_space_write(first_cpu->as, addr, MEMTXATTRS_CPU, =
data,
>                             out_len);
>=20
>         qtest_send(chr, "OK\n");
> diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
> index 4334ff866d4..80d90f3f7e3 100644
> --- a/target/arm/hvf/hvf.c
> +++ b/target/arm/hvf/hvf.c
> @@ -2464,9 +2464,9 @@ static int hvf_handle_exception(CPUState *cpu, =
hv_vcpu_exit_exception_t *excp)
>          */
>         if (iswrite) {
>             val =3D hvf_get_reg(cpu, srt);
> -            address_space_write(as, ipa, MEMTXATTRS_UNSPECIFIED, =
&val, len);
> +            address_space_write(as, ipa, MEMTXATTRS_CPU, &val, len);
>         } else {
> -            address_space_read(as, ipa, MEMTXATTRS_UNSPECIFIED, &val, =
len);
> +            address_space_read(as, ipa, MEMTXATTRS_CPU, &val, len);
>             if (sse) {
>                 val =3D sextract64(val, 0, len * 8);
>             }
> diff --git a/target/arm/whpx/whpx-all.c b/target/arm/whpx/whpx-all.c
> index ded42c980ba..a5f3a123197 100644
> --- a/target/arm/whpx/whpx-all.c
> +++ b/target/arm/whpx/whpx-all.c
> @@ -371,11 +371,11 @@ static int whpx_handle_mmio(CPUState *cpu, =
WHV_MEMORY_ACCESS_CONTEXT *ctx)
>         val =3D whpx_get_gp_reg(cpu, srt);
>         address_space_write(&address_space_memory,
>                             ctx->Gpa,
> -                            MEMTXATTRS_UNSPECIFIED, &val, len);
> +                            MEMTXATTRS_CPU, &val, len);
>     } else {
>         address_space_read(&address_space_memory,
>                            ctx->Gpa,
> -                           MEMTXATTRS_UNSPECIFIED, &val, len);
> +                           MEMTXATTRS_CPU, &val, len);
>         if (sse) {
>             val =3D sextract64(val, 0, len * 8);
>         }
> diff --git a/target/i386/hvf/hvf.c b/target/i386/hvf/hvf.c
> index 150598418e2..ae8da3e841b 100644
> --- a/target/i386/hvf/hvf.c
> +++ b/target/i386/hvf/hvf.c
> @@ -112,7 +112,7 @@ void hvf_handle_io(CPUState *env, uint16_t port, =
void *buffer,
>     uint8_t *ptr =3D buffer;
>=20
>     for (i =3D 0; i < count; i++) {
> -        address_space_rw(&address_space_io, port, =
MEMTXATTRS_UNSPECIFIED,
> +        address_space_rw(&address_space_io, port, MEMTXATTRS_CPU,
>                          ptr, size,
>                          direction);
>         ptr +=3D size;
> diff --git a/target/i386/nvmm/nvmm-all.c b/target/i386/nvmm/nvmm-all.c
> index 8a1af35ed32..b2c551d9322 100644
> --- a/target/i386/nvmm/nvmm-all.c
> +++ b/target/i386/nvmm/nvmm-all.c
> @@ -500,7 +500,7 @@ nvmm_vcpu_post_run(CPUState *cpu, struct =
nvmm_vcpu_exit *exit)
> static void
> nvmm_io_callback(struct nvmm_io *io)
> {
> -    MemTxAttrs attrs =3D { 0 };
> +    MemTxAttrs attrs =3D { .is_cpu =3D 1 };
>     int ret;
>=20
>     ret =3D address_space_rw(&address_space_io, io->port, attrs, =
io->data,
> @@ -519,7 +519,7 @@ static void
> nvmm_mem_callback(struct nvmm_mem *mem)
> {
>     /* TODO: Get CPUState via mem->vcpu? */
> -    address_space_rw(&address_space_memory, mem->gpa, =
MEMTXATTRS_UNSPECIFIED,
> +    address_space_rw(&address_space_memory, mem->gpa, MEMTXATTRS_CPU,
>                      mem->data, mem->size, mem->write);
>=20
>     /* Needed, otherwise infinite loop. */
> diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
> index df1c772eb30..70a14ab3719 100644
> --- a/target/i386/whpx/whpx-all.c
> +++ b/target/i386/whpx/whpx-all.c
> @@ -1174,7 +1174,7 @@ static void handle_io(CPUState *env, uint16_t =
port, void *buffer,
>     uint8_t *ptr =3D buffer;
>=20
>     for (i =3D 0; i < count; i++) {
> -        address_space_rw(&address_space_io, port, =
MEMTXATTRS_UNSPECIFIED,
> +        address_space_rw(&address_space_io, port, MEMTXATTRS_CPU,
>                          ptr, size,
>                          direction);
>         ptr +=3D size;
> diff --git a/target/microblaze/op_helper.c =
b/target/microblaze/op_helper.c
> index eb244faa7ee..38455d74355 100644
> --- a/target/microblaze/op_helper.c
> +++ b/target/microblaze/op_helper.c
> @@ -463,7 +463,7 @@ uint32_t HELPER(NAME)(CPUMBState *env, uint64_t =
ea)                     \
> {                                                                      =
 \
>     CPUState *cs =3D env_cpu(env);                                     =
   \
>     MemTxResult txres;                                                 =
 \
> -    TYPE ret =3D FUNC(cs->as, ea, MEMTXATTRS_UNSPECIFIED, &txres);    =
    \
> +    TYPE ret =3D FUNC(cs->as, ea, MEMTXATTRS_CPU, &txres);        \
>     if (unlikely(txres !=3D MEMTX_OK)) {                               =
   \
>         mb_transaction_failed_internal(cs, ea, ea, sizeof(TYPE),       =
 \
>                                        MMU_DATA_LOAD, GETPC());        =
 \
> @@ -482,7 +482,7 @@ void HELPER(NAME)(CPUMBState *env, uint32_t data, =
uint64_t ea)          \
> {                                                                      =
 \
>     CPUState *cs =3D env_cpu(env);                                     =
   \
>     MemTxResult txres;                                                 =
 \
> -    FUNC(cs->as, ea, data, MEMTXATTRS_UNSPECIFIED, &txres);           =
  \
> +    FUNC(cs->as, ea, data, MEMTXATTRS_CPU, &txres);             \
>     if (unlikely(txres !=3D MEMTX_OK)) {                               =
   \
>         mb_transaction_failed_internal(cs, ea, ea, sizeof(TYPE),       =
 \
>                                        MMU_DATA_STORE, GETPC());       =
 \
> diff --git a/target/riscv/kvm/kvm-cpu.c b/target/riscv/kvm/kvm-cpu.c
> index 32f18a1589f..188d513e62b 100644
> --- a/target/riscv/kvm/kvm-cpu.c
> +++ b/target/riscv/kvm/kvm-cpu.c
> @@ -1688,7 +1688,7 @@ bool kvm_arch_stop_on_emulation_error(CPUState =
*cs)
>=20
> static void kvm_riscv_handle_sbi_dbcn(CPUState *cs, struct kvm_run =
*run)
> {
> -    const MemTxAttrs attrs =3D MEMTXATTRS_UNSPECIFIED;
> +    const MemTxAttrs attrs =3D MEMTXATTRS_CPU;
>     g_autofree uint8_t *buf =3D NULL;
>     RISCVCPU *cpu =3D RISCV_CPU(cs);
>     target_ulong num_bytes;
> diff --git a/target/s390x/diag.c b/target/s390x/diag.c
> index f465a2eed23..bccdadbe4a1 100644
> --- a/target/s390x/diag.c
> +++ b/target/s390x/diag.c
> @@ -90,7 +90,7 @@ static void s390_ipl_read(CPUS390XState *env, =
uint64_t addr,
>         s390_cpu_pv_mem_read(env_archcpu(env), 0, data, size);
>     } else {
>         address_space_read(cpu_get_address_space(env_cpu(env), 0), =
addr,
> -                           MEMTXATTRS_UNSPECIFIED, data, size);
> +                           MEMTXATTRS_CPU, data, size);
>     }
> }
>=20
> @@ -101,7 +101,7 @@ static void s390_ipl_write(CPUS390XState *env, =
uint64_t addr,
>         s390_cpu_pv_mem_write(env_archcpu(env), 0, data, size);
>     } else {
>         address_space_write(cpu_get_address_space(env_cpu(env), 0), =
addr,
> -                            MEMTXATTRS_UNSPECIFIED, data, size);
> +                            MEMTXATTRS_CPU, data, size);
>     }
> }
>=20
> diff --git a/target/sparc/ldst_helper.c b/target/sparc/ldst_helper.c
> index 74d9cc1c966..d3fe626254b 100644
> --- a/target/sparc/ldst_helper.c
> +++ b/target/sparc/ldst_helper.c
> @@ -704,20 +704,20 @@ uint64_t HELPER(ld_asi)(CPUSPARCState *env, =
target_ulong addr,
>         switch (size) {
>         case 1:
>             ret =3D address_space_ldub(cs->as, access_addr,
> -                                     MEMTXATTRS_UNSPECIFIED, =
&result);
> +                                     MEMTXATTRS_CPU, &result);
>             break;
>         case 2:
>             ret =3D address_space_lduw_be(cs->as, access_addr,
> -                                        MEMTXATTRS_UNSPECIFIED, =
&result);
> +                                        MEMTXATTRS_CPU, &result);
>             break;
>         default:
>         case 4:
>             ret =3D address_space_ldl_be(cs->as, access_addr,
> -                                       MEMTXATTRS_UNSPECIFIED, =
&result);
> +                                       MEMTXATTRS_CPU, &result);
>             break;
>         case 8:
>             ret =3D address_space_ldq_be(cs->as, access_addr,
> -                                       MEMTXATTRS_UNSPECIFIED, =
&result);
> +                                       MEMTXATTRS_CPU, &result);
>             break;
>         }
>=20
> @@ -880,7 +880,7 @@ void HELPER(st_asi)(CPUSPARCState *env, =
target_ulong addr, uint64_t val,
>=20
>                 env->mxccdata[i] =3D address_space_ldq_be(cs->as,
>                                                         access_addr,
> -                                                        =
MEMTXATTRS_UNSPECIFIED,
> +                                                        =
MEMTXATTRS_CPU,
>                                                         &result);
>                 if (result !=3D MEMTX_OK) {
>                     /* TODO: investigate whether this is the right =
behaviour */
> @@ -907,7 +907,7 @@ void HELPER(st_asi)(CPUSPARCState *env, =
target_ulong addr, uint64_t val,
>                 hwaddr access_addr =3D (env->mxccregs[1] & =
0xffffffffULL) + 8 * i;
>=20
>                 address_space_stq_be(cs->as, access_addr, =
env->mxccdata[i],
> -                                     MEMTXATTRS_UNSPECIFIED, =
&result);
> +                                     MEMTXATTRS_CPU, &result);
>=20
>                 if (result !=3D MEMTX_OK) {
>                     /* TODO: investigate whether this is the right =
behaviour */
> @@ -1069,20 +1069,20 @@ void HELPER(st_asi)(CPUSPARCState *env, =
target_ulong addr, uint64_t val,
>             switch (size) {
>             case 1:
>                 address_space_stb(cs->as, access_addr, val,
> -                                  MEMTXATTRS_UNSPECIFIED, &result);
> +                                  MEMTXATTRS_CPU, &result);
>                 break;
>             case 2:
>                 address_space_stw_be(cs->as, access_addr, val,
> -                                     MEMTXATTRS_UNSPECIFIED, =
&result);
> +                                     MEMTXATTRS_CPU, &result);
>                 break;
>             case 4:
>             default:
>                 address_space_stl_be(cs->as, access_addr, val,
> -                                     MEMTXATTRS_UNSPECIFIED, =
&result);
> +                                     MEMTXATTRS_CPU, &result);
>                 break;
>             case 8:
>                 address_space_stq_be(cs->as, access_addr, val,
> -                                     MEMTXATTRS_UNSPECIFIED, =
&result);
> +                                     MEMTXATTRS_CPU, &result);
>                 break;
>             }
>             if (result !=3D MEMTX_OK) {
> --=20
> MST
>=20


