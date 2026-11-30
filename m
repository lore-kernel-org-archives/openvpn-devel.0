Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594A5606A31C
	for <openvpn-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=aNfgcQGS;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=VtCNHkfv;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=GohLjvh8;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=e2AbG41N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0darpEqdMwDqwnAEYM35YAIUbLXwJNEuQfPZUGbS58c=; b=aNfgcQGSZNua3DkC9fU0mDwdZH
	1BLNhfY85pbX3YQmdytjUejExSzizvkHochAbTIFDF0RjCVs2rr1BeyXzrRMDvdfWTyNzNU9g4wXU
	lpGZbzYt8vx70ZhhIrTmW9PYLoDrQgu+XZDc9l3KDwBlMWcg2qSbGd0vpPp7slqFGpz8=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xXytz-000000002l6-0FRB;
	Mon, 30 Nov 2026 10:46:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xXytx-000000002ky-02UP
 for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:46:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K4UvR4lYIr3QTfXnP189Fq08bFpfbS0830VEUHGljq8=; b=VtCNHkfvXvixL016hUJiaioi0U
 B7/ntoAD36KB2r8D1m211KjcSZSTOOUiqVM/Lfl9W/Y28epf0By7fP/gTo3Z2W51+J/52GljhsrJS
 yXrN/f8zHTPTTFgjZZrTwYqn5ByLjS8vEg98ETUH83RcgrYigp6hDXfVZOSMnnrXXQQs=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=K4UvR4lYIr3QTfXnP189Fq08bFpfbS0830VEUHGljq8=; b=GohLjvh8UIVVMP5vd9HpI0PEDq
 tA0dPam+nNxx99UP4HUtKq07nQ5dZa/KNc+6ZAfIA5mb0J/gC3cJvTLBi/4hP3oyiNU/TtgxNcDQL
 tGcViXIfSvfc+xUmSBmW/ySY4Ybx1sI2XBq+pfaXnsWfNYE2E3n+n5yjnuVxAUPmYjIA=;
Received: from mail-wm1-f52.google.com ([209.85.128.52])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xXytt-000000002Yn-0rqP for openvpn-devel@lists.sourceforge.net;
 Mon, 30 Nov 2026 10:46:28 +0000
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso45822585e9.1
 for <openvpn-devel@lists.sourceforge.net>;
 Mon, 30 Nov 2026 02:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1796035578; x=1796640378; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=K4UvR4lYIr3QTfXnP189Fq08bFpfbS0830VEUHGljq8=;
 b=e2AbG41NtqzrkwCJTnQZs9+iOGSoK9eNV96CITGn8fkZsifhyyL1cP1koUmidjPiyv
 hQJ/jtnOrJ70iCR66//n9BVLmKkh5owmBNTqQxfksgTPhUy5lBRn5F5Hpw5m6ozVO4eT
 Ai3dtLJNmNVJVEEbQTgOE8ukx7cQj4KomCWn8QLPltcqAEd0fEuVIdDybVrX7sjGcizY
 4XcU8xmRW/TBshD4OnDFIOm7oDTMpfBOAWp+xU/1jharP1n9eRsr0a7IpL9WVaXC0PDn
 QMvMcoG1R5b0o0giS/14uR9nkbxHvLeT0uythTv23ZK/WGsj0tZkD/NYUinpGyGtU2OG
 8ueQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796035578; x=1796640378;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=K4UvR4lYIr3QTfXnP189Fq08bFpfbS0830VEUHGljq8=;
 b=JldOmmisDKrg/lbm4Qny+n3RzQFiWnoLpYOGRnMKsQOC0aLu6H2BynreHl7JDKz6Eo
 RTkWL9UbOjyc2Hx7Pogkd7gfhtZpZlvlKZL4LBE0GZ0JbDWNb3L2IDS44yoQvOVdYkwI
 qdB+fNE+a7EwROosZQPzljb/7XaImG04xWc79l6Dd6ilTOA0GBj+b6UVKiDUPKc3EZSd
 YY91XhSTUaM8cOLD7rxLXvqSDwlClAAQgDFqgZoMCyEJcupPVjamk3yEo3BTfTrFhtqV
 k5nkThKbyd6rkyV63QumFb2xV529RCupLTlzqyDLuWA/fa7Cn8V3TFiKOuZpIuo1avBV
 NvzA==
X-Gm-Message-State: APuU4Z9RjFi1qScz8eC/YNEhTFBm2pBYMlpeuPfWvDuEUIA4tmWKRyAy
 T2ZRpXd5jlC0r3fzHAiwAy2qN2fnTWU1fOm2fYXtGvfDMvDkCUBX0TNls/dSzu0k2x9r8x18LH/
 Qfbn4aEsqAiKM4T0F8HWQHnlfezTIxKyeTzq7EVurFNA/N6R/T46J5HyApKX4DVYbo0mU
X-Gm-Gg: AZFdTZdcH8A2q2Q5e7K8uiW9oSc1tMY7VJTq9dPn0eeir+EonaXf87IiMXfA+iJp0tf
 y7WY0JX5qL1mSm5RbtejAPTQ+jMMYp3XZkY1foPjcSVvw5ACqUVJIp8QKNeCDcBI7D5CiiCXDm4
 q52Sx6IxpJz7J6LIH6m2mbqwFOBcziZEDDeH2kDlXpOjfzt8t9ACSnqk65SmMgrURhIym5xGlUP
 aSoFDGHFwgYXOpK1g1KV2uTD19T3STHG6XLWiapJjZj/7lGoimWL0KwzQdNtyKICLvemPqGdmko
 xGDsZXMDb65ExZTk7Ys5eoro32Glwf46aOtURylYD9TlH3bu6YDiyr7+7mM+vCXSzpU+HMKZDTx
 Cm297waAhdLFWf2T6iPBQM0/Xx0iz/k3pjgf7N++eFr6NLU00OGQaHEDPhvALBuuDgU5vU7G5tE
 k3PoRVnoERHSnJ3BpizQSGhMAwV1fQDEzG6tgbQrPO2MT3hQAuky+P+0u6AzI8643xairMKTxti
 xkqcyQXXFKhSreYHpbMtNxJvGVOsH0LL325z2Q9jJbTql1kc8RpwWRHG5hmBF3LTnnStbcPXwHE
 zhtpKQc2eNnwWNpUGI2LZmPMsfGHP54xgkVYTIy+hqHsvDSYG7qIBGTpgMCRPvdfSiEK/q58+ua
 q65kVM++m5qF6OvJaooISIAAG8pvS1KTG94H0wUnoK/vVPQj+Bc4U6gNXV5LszzU4v/BYqIk3Kh
 PWobbKZChmxs6A1vIFRCNdDNyk4Tl0zhcl7tUg
X-Received: by 2002:a05:600c:6219:b0:4bb:a5f1:fc5f with SMTP id
 5b1f17b1804b1-4bba60168f3mr343732375e9.26.1796035578457; 
 Mon, 30 Nov 2026 02:46:18 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbc98e876asm19472165e9.7.2026.11.30.02.46.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 02:46:18 -0800 (PST)
X-Google-Original-From: "Gert Doering (Code Review)"
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Mon, 30 Nov 2026 10:46:16 +0000
To: =?UTF-8?Q?R=C4=83zvan_Cojocaru?= <razvanc@mailbox.org>,
 Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 3
X-Gerrit-Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942
X-Gerrit-Change-Number: 2208
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2208?usp=email>
X-Gerrit-Commit: d3eadb7af670e3f200bae3ba9c3befc35b643b2e
In-Reply-To: <gerrit.1794904611000.Ibd316e5c3e6a0fb600ec4817aa079554464fd942@gerrit.openvpn.net>
References: <gerrit.1794904611000.Ibd316e5c3e6a0fb600ec4817aa079554464fd942@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk0OTA0NjExMDAwLkliZDMxNmU1YzNlNmEwZmI2MDBlYzQ4MTdhYTA3OTU1NDQ2NGZkOTQyQGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <c11ed03960eebbf3e926bcef02a927bd2238ff06-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: 0.8 (/)
X-Headers-End: 1xXytt-000000002Yn-0rqP
Subject: [Openvpn-devel] [S] Change in openvpn[master]: clinat: locate the
 TCP/UDP header via the IP header length
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: "Gert Doering \(Code Review\) via Openvpn-devel"
 <openvpn-devel@lists.sourceforge.net>
Reply-To: gert@greenie.muc.de, arne-openvpn@rfc2549.org, razvanc@mailbox.org,
 openvpn-devel@lists.sourceforge.net, antonio@mandelbit.com
Cc: "Gert Doering \(Code Review\)" <gerrit@openvpn.net>,
 openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============7637910582675403768=="
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	PDS_BAD_THREAD_QP_64,SPF_HELO_PASS,SPF_PASS,T_KAM_HTML_FONT_INVALID,
	WEIRD_PORT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7637910582675403768==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="RP75U6gJ0Rs="; charset=UTF-8

--RP75U6gJ0Rs=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Gert Doering has uploaded a new patch set (#3) to the change originally cre=
ated by R=C4=83zvan Cojocaru=2E ( https://gerrit=2Eopenvpn=2Enet/c/openvpn/=
+/2208?usp=3Demail )

The following approvals got outdated and were removed=
:
Code-Review+2 by Antonio Quartulli


Change subject: clinat: locate the T=
CP/UDP header via the IP header length
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E

clinat: locate the TCP/UDP header via the IP head=
er length

client_nat_transform() adjusted the TCP/UDP checksum at a fixed =
offset
of 20 bytes=2E With IP options this rewrote the UDP destination port=
 or
the TCP data offset and flags instead, and for non-first fragments it
m=
odified payload bytes=2E Use the header length from the IP header and
skip =
the transport checksum for non-first fragments, as mss_fixup_ipv4()
does=2E=


Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942
Signed-off-by: Razva=
n Cojocaru <razvanc@mailbox=2Eorg>
Acked-by: Antonio Quartulli <antonio@man=
delbit=2Ecom>
Gerrit URL: https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2208
M=
essage-Id: <20261129171625=2E15648-1-gert@greenie=2Emuc=2Ede>
URL: https://=
www=2Email-archive=2Ecom/openvpn-devel@lists=2Esourceforge=2Enet/msg42161=
=2Ehtml
Signed-off-by: Gert Doering <gert@greenie=2Emuc=2Ede>
---
M src/ope=
nvpn/clinat=2Ec
1 file changed, 20 insertions(+), 7 deletions(-)


  git pu=
ll ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/08/2208/3

diff =
--git a/src/openvpn/clinat=2Ec b/src/openvpn/clinat=2Ec
index fc4acef=2E=2E=
a046324 100644
--- a/src/openvpn/clinat=2Ec
+++ b/src/openvpn/clinat=2Ec
@@=
 -247,32 +247,45 @@
 
         ADJUST_CHECKSUM(accumulate, h->ip=2Echeck);
=
 
+        /* The TCP/UDP header follows any IP options, and only the first=

+         * fragment carries it=2E */
+        const int hlen =3D OPENVPN_=
IPH_GET_LEN(h->ip=2Eversion_len);
+        struct buffer l4 =3D *ipbuf;
+  =
      if ((ntohs(h->ip=2Efrag_off) & OPENVPN_IP_OFFMASK) || hlen < (int)siz=
eof(struct openvpn_iphdr)
+            || !buf_advance(&l4, hlen))
+       =
 {
+            return;
+        }
+
         if (h->ip=2Eprotocol =3D=3D O=
PENVPN_IPPROTO_TCP)
         {
-            if (BLENZ(ipbuf) >=3D sizeof(st=
ruct openvpn_iphdr) + sizeof(struct openvpn_tcphdr))
+            if (BLENZ=
(&l4) >=3D sizeof(struct openvpn_tcphdr))
             {
-                A=
DJUST_CHECKSUM(accumulate, h->u=2Etcp=2Echeck);
+                struct ope=
nvpn_tcphdr *tcp =3D (struct openvpn_tcphdr *)BPTR(&l4);
+                A=
DJUST_CHECKSUM(accumulate, tcp->check);
             }
         }
         =
else if (h->ip=2Eprotocol =3D=3D OPENVPN_IPPROTO_UDP)
         {
-         =
   if (BLENZ(ipbuf) >=3D sizeof(struct openvpn_iphdr) + sizeof(struct openv=
pn_udphdr))
+            if (BLENZ(&l4) >=3D sizeof(struct openvpn_udphdr))=

             {
+                struct openvpn_udphdr *udp =3D (struct ope=
nvpn_udphdr *)BPTR(&l4);
+
                 /* RFC 768: a UDP checksum of 0=
 means "no checksum computed"=2E
                  * Do not run the increme=
ntal adjustment over a non-checksum,
                  * or we will write a=
 bogus non-zero value into the field=2E
                  */
-             =
   if (h->u=2Eudp=2Echeck)
+                if (udp->check)
               =
  {
-                    ADJUST_CHECKSUM(accumulate, h->u=2Eudp=2Echeck);
+=
                    ADJUST_CHECKSUM(accumulate, udp->check);
 
-           =
         if (!h->u=2Eudp=2Echeck)
+                    if (!udp->check)
   =
                  {
                         /* RFC 768: a computed checksu=
m of 0 must be transmitted
                          * as 0xFFFF (one-compl=
ement), because 0 is reserved for
                          * "no checksum =
computed"
                          */
-                        h->u=2Eudp=
=2Echeck =3D 0xFFFF;
+                        udp->check =3D 0xFFFF;
      =
               }
                 }
             }

-- 
To view, visit http=
s://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2208?usp=3Demail
To unsubscribe, or =
for help writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/setting=
s?usp=3Demail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerr=
it-Branch: master
Gerrit-Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd9=
42
Gerrit-Change-Number: 2208
Gerrit-PatchSet: 3
Gerrit-Owner: R=C4=83zvan =
Cojocaru <razvanc@mailbox=2Eorg>
Gerrit-Reviewer: Antonio Quartulli <antoni=
o@mandelbit=2Ecom>
Gerrit-Reviewer: Arne Schwabe <arne-openvpn@rfc2549=2Eor=
g>
Gerrit-CC: openvpn-devel <openvpn-devel@lists=2Esourceforge=2Enet>

--RP75U6gJ0Rs=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p>Gert Doering <str=
ong>uploaded patch set #3</strong> to the change originally created by R=C4=
=83zvan Cojocaru=2E</p><p><a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openv=
pn/+/2208?usp=3Demail">View Change</a></p><p>The following approvals got ou=
tdated and were removed:
Code-Review+2 by Antonio Quartulli</p><pre class=
=3D"blocks" style=3D"font-family: monospace,monospace; white-space: pre-wra=
p;">clinat: locate the TCP/UDP header via the IP header length<br><br>clien=
t_nat_transform() adjusted the TCP/UDP checksum at a fixed offset<br>of 20 =
bytes=2E With IP options this rewrote the UDP destination port or<br>the TC=
P data offset and flags instead, and for non-first fragments it<br>modified=
 payload bytes=2E Use the header length from the IP header and<br>skip the =
transport checksum for non-first fragments, as mss_fixup_ipv4()<br>does=2E<=
br><br>Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942<br>Signed-off-b=
y: Razvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt;<br>Acked-by: Antonio Quart=
ulli &lt;antonio@mandelbit=2Ecom&gt;<br>Gerrit URL: https://gerrit=2Eopenvp=
n=2Enet/c/openvpn/+/2208<br>Message-Id: &lt;20261129171625=2E15648-1-gert@g=
reenie=2Emuc=2Ede&gt;<br>URL: https://www=2Email-archive=2Ecom/openvpn-deve=
l@lists=2Esourceforge=2Enet/msg42161=2Ehtml<br>Signed-off-by: Gert Doering =
&lt;gert@greenie=2Emuc=2Ede&gt;<br>---<br>M src/openvpn/clinat=2Ec<br>1 fil=
e changed, 20 insertions(+), 7 deletions(-)<br><br></pre><pre class=3D"bloc=
ks" style=3D"font-family: monospace,monospace; white-space: pre-wrap;">git =
pull ssh://gerrit=2Eopenvpn=2Enet:29418/openvpn refs/changes/08/2208/3</pre=
><pre style=3D"font-family: monospace,monospace; white-space: pre-wrap;"><s=
pan>diff --git a/src/openvpn/clinat=2Ec b/src/openvpn/clinat=2Ec</span><br>=
<span>index fc4acef=2E=2Ea046324 100644</span><br><span>--- a/src/openvpn/c=
linat=2Ec</span><br><span>+++ b/src/openvpn/clinat=2Ec</span><br><span>@@ -=
247,32 +247,45 @@</span><br><span> </span><br><span>         ADJUST_CHECKSU=
M(accumulate, h-&gt;ip=2Echeck);</span><br><span> </span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+        /* The TCP/UDP header follows any IP=
 options, and only the first</span><br><span style=3D"color: hsl(120, 100%,=
 40%);">+         * fragment carries it=2E */</span><br><span style=3D"colo=
r: hsl(120, 100%, 40%);">+        const int hlen =3D OPENVPN_IPH_GET_LEN(h-=
&gt;ip=2Eversion_len);</span><br><span style=3D"color: hsl(120, 100%, 40%);=
">+        struct buffer l4 =3D *ipbuf;</span><br><span style=3D"color: hsl=
(120, 100%, 40%);">+        if ((ntohs(h-&gt;ip=2Efrag_off) &amp; OPENVPN_I=
P_OFFMASK) || hlen &lt; (int)sizeof(struct openvpn_iphdr)</span><br><span s=
tyle=3D"color: hsl(120, 100%, 40%);">+            || !buf_advance(&amp;l4, =
hlen))</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        {</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+            return;</sp=
an><br><span style=3D"color: hsl(120, 100%, 40%);">+        }</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+</span><br><span>         if (h-&=
gt;ip=2Eprotocol =3D=3D OPENVPN_IPPROTO_TCP)</span><br><span>         {</sp=
an><br><span style=3D"color: hsl(0, 100%, 40%);">-            if (BLENZ(ipb=
uf) &gt;=3D sizeof(struct openvpn_iphdr) + sizeof(struct openvpn_tcphdr))</=
span><br><span style=3D"color: hsl(120, 100%, 40%);">+            if (BLENZ=
(&amp;l4) &gt;=3D sizeof(struct openvpn_tcphdr))</span><br><span>          =
   {</span><br><span style=3D"color: hsl(0, 100%, 40%);">-                A=
DJUST_CHECKSUM(accumulate, h-&gt;u=2Etcp=2Echeck);</span><br><span style=3D=
"color: hsl(120, 100%, 40%);">+                struct openvpn_tcphdr *tcp =
=3D (struct openvpn_tcphdr *)BPTR(&amp;l4);</span><br><span style=3D"color:=
 hsl(120, 100%, 40%);">+                ADJUST_CHECKSUM(accumulate, tcp-&gt=
;check);</span><br><span>             }</span><br><span>         }</span><b=
r><span>         else if (h-&gt;ip=2Eprotocol =3D=3D OPENVPN_IPPROTO_UDP)</=
span><br><span>         {</span><br><span style=3D"color: hsl(0, 100%, 40%)=
;">-            if (BLENZ(ipbuf) &gt;=3D sizeof(struct openvpn_iphdr) + siz=
eof(struct openvpn_udphdr))</span><br><span style=3D"color: hsl(120, 100%, =
40%);">+            if (BLENZ(&amp;l4) &gt;=3D sizeof(struct openvpn_udphdr=
))</span><br><span>             {</span><br><span style=3D"color: hsl(120, =
100%, 40%);">+                struct openvpn_udphdr *udp =3D (struct openvp=
n_udphdr *)BPTR(&amp;l4);</span><br><span style=3D"color: hsl(120, 100%, 40=
%);">+</span><br><span>                 /* RFC 768: a UDP checksum of 0 mea=
ns &quot;no checksum computed&quot;=2E</span><br><span>                  * =
Do not run the incremental adjustment over a non-checksum,</span><br><span>=
                  * or we will write a bogus non-zero value into the field=
=2E</span><br><span>                  */</span><br><span style=3D"color: hs=
l(0, 100%, 40%);">-                if (h-&gt;u=2Eudp=2Echeck)</span><br><sp=
an style=3D"color: hsl(120, 100%, 40%);">+                if (udp-&gt;check=
)</span><br><span>                 {</span><br><span style=3D"color: hsl(0,=
 100%, 40%);">-                    ADJUST_CHECKSUM(accumulate, h-&gt;u=2Eud=
p=2Echeck);</span><br><span style=3D"color: hsl(120, 100%, 40%);">+        =
            ADJUST_CHECKSUM(accumulate, udp-&gt;check);</span><br><span> </=
span><br><span style=3D"color: hsl(0, 100%, 40%);">-                    if =
(!h-&gt;u=2Eudp=2Echeck)</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                    if (!udp-&gt;check)</span><br><span>              =
       {</span><br><span>                         /* RFC 768: a computed ch=
ecksum of 0 must be transmitted</span><br><span>                          *=
 as 0xFFFF (one-complement), because 0 is reserved for</span><br><span>    =
                      * &quot;no checksum computed&quot;</span><br><span>  =
                        */</span><br><span style=3D"color: hsl(0, 100%, 40%=
);">-                        h-&gt;u=2Eudp=2Echeck =3D 0xFFFF;</span><br><s=
pan style=3D"color: hsl(120, 100%, 40%);">+                        udp-&gt;=
check =3D 0xFFFF;</span><br><span>                     }</span><br><span>  =
               }</span><br><span>             }</span><br></pre><p>To view,=
 visit <a href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2208?usp=3Dema=
il">change 2208</a>=2E To unsubscribe, or for help writing mail filters, vi=
sit <a href=3D"https://gerrit=2Eopenvpn=2Enet/settings?usp=3Demail">setting=
s</a>=2E</p><div itemscope itemtype=3D"http://schema=2Eorg/EmailMessage"><d=
iv itemscope itemprop=3D"action" itemtype=3D"http://schema=2Eorg/ViewAction=
"><link itemprop=3D"url" href=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+=
/2208?usp=3Demail"/><meta itemprop=3D"name" content=3D"View Change"/></div>=
</div>

<div style=3D"display:none"> Gerrit-MessageType: newpatchset </div>=

<div style=3D"display:none"> Gerrit-Project: openvpn </div>
<div style=3D"=
display:none"> Gerrit-Branch: master </div>
<div style=3D"display:none"> Ge=
rrit-Change-Id: Ibd316e5c3e6a0fb600ec4817aa079554464fd942 </div>
<div style=
=3D"display:none"> Gerrit-Change-Number: 2208 </div>
<div style=3D"display:=
none"> Gerrit-PatchSet: 3 </div>
<div style=3D"display:none"> Gerrit-Owner:=
 R=C4=83zvan Cojocaru &lt;razvanc@mailbox=2Eorg&gt; </div>
<div style=3D"di=
splay:none"> Gerrit-Reviewer: Antonio Quartulli &lt;antonio@mandelbit=2Ecom=
&gt; </div>
<div style=3D"display:none"> Gerrit-Reviewer: Arne Schwabe &lt;=
arne-openvpn@rfc2549=2Eorg&gt; </div>
<div style=3D"display:none"> Gerrit-C=
C: openvpn-devel &lt;openvpn-devel@lists=2Esourceforge=2Enet&gt; </div>

</=
body></html>
--RP75U6gJ0Rs=--


--===============7637910582675403768==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============7637910582675403768==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============7637910582675403768==--

